From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zig.hook` probably shouldn't rely on `-Dcpu=baseline`
Date: Mon, 07 Aug 2023 10:59:38 +0000
Message-ID: <247719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247719
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/NixOS/nixpkgs/pull/242397 introduced the `zig.hook`.

Currently, it aims for reproducibility by passing the `-Dcpu=baseline` flag, as shown here:
https://github.com/NixOS/nixpkgs/blob/a85a699e40708b452d36c70725396ff67dc48e66/pkgs/development/compilers/zig/setup-hook.sh#L23

With the current `zig.hook`, I have two concerns:
1. Is it possible to cross-compile Zig packages using Nix?

Cross-compiling `poop`:
```sh-session
$ git describe
22.05-pre-177775-ga157ed02d34
$ nix build .#pkgsCross.aarch64-multiplatform.poop
error: builder for '/nix/store/9zzp86jir6bc64vv3b9h7i69ams4kaix-poop-aarch64-unknown-linux-gnu-0.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #6 succeeded at 530 (offset -8 lines).
       > Hunk #7 succeeded at 647 (offset -8 lines).
       > patching file src/progress.zig
       > updateAutotoolsGnuConfigScriptsPhase
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > building
       > build flags: -Doptimize=ReleaseSafe -Dcpu=baseline
       > error: AccessDenied
       For full logs, run 'nix log /nix/store/9zzp86jir6bc64vv3b9h7i69ams4kaix-poop-aarch64-unknown-linux-gnu-0.4.0.drv'.
```
I chose `poop` as it's a small and pure Zig project maintained by one of the Zig members. `waylock` might also make a good candidate for a package that makes use of C interop. Not too sure if this build issue is caused by the current behaviour of `zig.hook`, however.

2. Can users pass arbitrary targets to Zig packages built with Nix, or would the default flag cause a compile error?

Example of passing a new baseline to a build system on top of an existing one:
```sh-session
$ zig init-exe
info: Created build.zig
info: Created src/main.zig
info: Next, try `zig build --help` or `zig build run`
$ zig build -Dcpu=baseline -Dcpu=x86_64_v4
error: Expected -Dcpu to be a string, but received a list.
<omitted>
```
### Expected behavior
I'll quote @andrewrk's comment at https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1416592467:
>I think a better way would be accessing the desired target architecture, operating system along with minimum/maximum OS version, and ABI, along with potentially the glibc version, from nix, and then specifying these via the standard `-Dtarget` option. I'm happy to assist in getting this working.

### Additional context
I think the following Guix patch by ekaitz is a great example: https://issues.guix.gnu.org/60889.

In the future, https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653 should be implemented so one can pass `--override-host-target <target>` and `--override-host-cpu <cpu>` instead.

### Notify maintainers
@AndersonTorres for writing the hook?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247719
