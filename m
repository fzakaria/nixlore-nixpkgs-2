From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Sat, 05 Sep 2020 12:16:01 +0000
Message-ID: <96449.c687602461@nixpkgs.nixlore.dev>
In-Reply-To: <96449@nixpkgs.nixlore.dev>
References: <96449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96449#issuecomment-687602461
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Goland flat out crashes with a SIGSEGV on my machine: 

```
OpenJDK 64-Bit Server VM warning: Option UseConcMarkSweepGC was deprecated in version 9.0 and will likely be removed in a future release.
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f8252561692, pid=12900, tid=12901
#
# JRE version: OpenJDK Runtime Environment (11.0.7) (build 11.0.7+0-adhoc..source)
# Java VM: OpenJDK 64-Bit Server VM (11.0.7+0-adhoc..source, mixed mode, tiered, compressed oops, concurrent mark sweep gc, linux-amd64)
# Problematic frame:
# V  [libjvm.so+0x82a692]  InstanceKlass::initialize_impl(Thread*)+0x492
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/vac1gmzh1xmk3s7w9pbjvirxqsg1npn0-systemd-243.7/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home///nixpkgs/core.12900)
#
# An error report file with more information is saved as:
# /home//java_error_in_GOLAND_12900.log
#
# If you would like to submit a bug report, please visit:
#   http://bugreport.java.com/bugreport/crash.jsp
#
/nix/store/d2zaxh9z4v1bsv551dqs088dn1ckvb85-goland-2020.2.2/goland-2020.2.2/bin/goland.sh: line 229: 12900 Aborted                 (core dumped) "$JAVA_BIN" -classpath "$CLASSPATH" ${VM_OPTIONS} "-XX:ErrorFile=$HOME/java_error_in_GOLAND_%p.log" "-XX:HeapDumpPath=$HOME/java_error_in_GOLAND.hprof" -Didea.vendor.name=${PRODUCT_VENDOR} -Didea.paths.selector=${PATHS_SELECTOR} "-Djb.vmOptionsFile=$VM_OPTIONS_FILE" ${IDE_PROPERTIES_PROPERTY} -Didea.platform.prefix=GoLand com.intellij.idea.Main "$@"
```

I've been seeing this lately with the current version as well so it might not be related to the update itself but rather some issue in my setup.

Full crashlog: https://gist.github.com/kolaente/1e3dc68c69ecaacd5c4f8389bf9ab778
