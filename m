From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Detecting dependencies in optimised binaries fails when using a custom Nix store prefix
Date: Thu, 20 Jan 2022 21:20:08 +0000
Message-ID: <155947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155947
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
We use custom Nix store prefixes, and have found that our Nix-built Bazel 3 fails at runtime when building TensorFlow in the Nix sandbox. The error is:
```
FATAL: Could not find system javabase. Ensure JAVA_HOME is set, or javac is on your PATH.
```
The same Bazel binary works outside the sandbox and with different Nix store prefixes (including /nix and others).  This is presumably why the problem has not been noticed before.

After some investigation, we have tracked the issue down to Bazel not finding the Nix-generated bazel-rc file in the sandbox.  The bazel-rc file path is added via Nix-specific patch, and is used to override the `--server_javabase` flag to point to Java. When Bazel runs in the sandbox, the path is not included, and Bazel falls back on other logic to find the rc file (which fails), and it therefore continues with default settings and fails to find Java. Outside the sandbox the path is visible (as long as it's not GCed, I suppose!) and so Bazel works. Inspecting the bazel output store path with `nix-store -q --references` shows the bazel-rc path is missing from the broken case and present in a working case.

After further investigation, we have found this to be caused by GCC optimisations applied to the string literal containing the path to the bazel-rc file, leading it to be truncated within the binary.  Usually this does not matter since the hash part of the path (which is what Nix scans for) is intact.  However in the case of one of the store prefixes we are using, the string is truncated in such a way that the hash part is missing the last two characters.  This means that the dependency scan fails to find it, and the bazel-rc store path is not added as a reference to the bazel output.  I have included some detail below on the optimisation which causes this failure.  Note that the binary still 'knows' the full path to the bazel-rc, it's just not a contiguous ASCII string in the binary.

### Steps To Reproduce
Steps to demonstrate the issue with regular NixOS 21.11:
1. `nix-build -A pkgs.python3Packages.bazel_3`, producing (for example) `/nix/store/01wbznph6q7dyh17nrzc0psdpriksrl4-bazel-3.7.2`
2. Find the bazel-rc path
  ```
  nix-store -q --requisites /nix/store/01wbznph6q7dyh17nrzc0psdpriksrl4-bazel-3.7.2 | grep bazel-rc
  /nix/store/3ysisg4r89zv7ig25l2q3k3g0bjxx3k7-bazel-rc
  ```
3. Look for the hash in the binary
  ```
  strings /nix/store/01wbznph6q7dyh17nrzc0psdpriksrl4-bazel-3.7.2/bin/bazel-3.7.2-linux-x86_64 | grep 3ysisg4r89zv7ig25l2q3k3g0bjxx3k7 
 src/main/cpp/blaexit_code_to_use[0:0:0:0:0:0:0:1src/main/cpp/bazel_startup_optio/nix/store/3ysisg4r89zv7ig25l2q3k3g0bjxx3k7-bazesrc/main/cpp/option_processor.cc--rc_source=clie--default_override=0:common=--emignore_all_rc_fisrc/main/cpp/rc_embedded_tools/jsrc/main/cpp/staon the command l--incompatible_enable_execution_--noincompatible_enable_executiojavalog.properti-Dcom.google.devtools.build.lib.util.LogHandlerQuerier.class=com.google.devtools.build.lib.util.SimpleLogHandleroutput_user_rootfailure_detail_ocom.google.devtools.build.lib.util.SingleLineForbatch_cpu_scheduexpand_configs_ifatal_event_bus_idle_server_taskincompatible_enable_execution_trshutdown_on_low_unlimit_coredumpwrite_command_lowindows_enable_sconnect_timeout_unix_digest_hashhost_jvm_profileinvocation_policze_util_posix.cccouldn't create Failed to write ze_util_linux.ccserver/server.stserver.starttimeCouldn't initialize byte buffer grpc.default_compression_algoritgrpc.grpclb_fallgrpc.max_receivegrpc.max_send_megrpc.resource_qugrpc.primary_usegrpc.lb_policy_ngrpc.service_con
```
  Note the string specifying the bazel-rc path is truncated in the binary (`/nix/store/3ysisg4r89zv7ig25l2q3k3g0bjxx3k7-baze`, missing the trailing `l-rc`).  In this case it doesn't cause a problem since the hash is still intact.

Steps to reproduce the actual failure:
1. Build a Nix with a custom prefix.  `/x/yyy/zzzz` reproduces the problem (but many others do not, including some longer paths!).
2. Build `pkgs.python3Packages.tensorflow` with the sandbox enabled.  This fails to run bazel with the above error.
3. If you inspect the bazel binary being used, searching for `/x/yyy/zzzz` using `strings` as above, you'll find the path is truncated: `/x/yyy/zzzz/store/ldg7np1ajgknzx38bhzlbdbr3z7a6d` vs `/x/yyy/zzzz/store/ldg7np1ajgknzx38bhzlbdbr3z7a6dzd-bazel-rc`.  In this case, the last two characters of the hash are missing, which means the dependency scan fails to pick the dependency up.

We are hitting this problem using nixpkgs 21.05 and Nix 2.3.11, but I have verified the same issue affects Tensorflow+Bazel on NixOS 21.11 (it just doesn't cause a failure).  bazel_4 is affected similarly to bazel_3.

We have a patch to manually add the dependency to work around the issue, which I'll submit in a pull request.  However it should be noted that this problem could potentially affect _any_ Nix-built C++ binary with the right flags and an 'unlucky' prefix.  Unfortunately we're not away of a general overall fix for this, aside from patching individual package expressions.

### Expected behavior
One would expect the reference to be picked up from the path embedded in the binary, and bazel to run correctly both in and out of the sandbox.

### Additional context
The following program can be used to reproduce the problem with just GCC:
```
#include <iostream>                                                            
#include <string>                                                              
                                                                               
struct Foo {                                                                   
    Foo() : x("/x/yyy/zzzz/store/ldg7np1ajgknzx38bhzlbdbr3z7a6dzd-bazel-rc") {}
    std::string x;                                                             
};                                                                             
                                                                               
int main()                                                                     
{                                                                              
    const Foo foo;                                                             
    std::cout << "FOO: " << foo.x << std::endl;                                
}                                                                              
```
The failure can be reproduced with this (using GCC 10):
```
g++ -std=c++17 -O2 string_test.cpp
strings a.out | grep '/x/yyy/zzzz.*bazel-rc' >/dev/null && echo succeeded || echo failed
```
We investigated the generated assembler, and (briefly) the code uses SSE instructions to load 16-byte chunks of the string literal into memory (which is presumably why the string is truncated to 48 characters).  The remaining characters are loaded directly as constants in the code, hence they are not contiguous with the rest of the string in the binary.

The circumstances under which GCC applies the optimisation appears to vary by version and flags, but with GCC 10 we see it using -O2 and C++17 and later.  GCC 8 seems to apply it for earlier std versions. SSE instructions are presumably required (default on x86-64).

### Notify maintainers
@mboes @Profpatsch
@NixOS/bazel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155947
