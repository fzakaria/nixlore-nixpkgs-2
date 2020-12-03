From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: allow to be built on remote builder
Date: Thu, 03 Dec 2020 11:06:09 +0000
Message-ID: <105675.c737871557@nixpkgs.nixlore.dev>
In-Reply-To: <105675@nixpkgs.nixlore.dev>
References: <105675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105675#issuecomment-737871557
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am not sure this change is required at all. I've been remote building kernels for my aarch64 machines for a while now. The build machine doesn't have the binfmt setup so whenever it has to build aarch64 derivations it does so on a remote machine.
> > What error did you run into without this change and how did you setup the remote builders?
>
> ```
> $ nix-build -A linux_ayufan_5_9 --system 'aarch64-linux' -j 0
> these 2 derivations will be built:
>   /nix/store/ry84gwy7ypqj6qym3k0y1jvadcajnbpn-installkernel.drv
>   /nix/store/pzdgpi52xf7d1v8jmhnav53axrlq538d-linux-5.9.0-1145-ayufan.drv
> building '/nix/store/ry84gwy7ypqj6qym3k0y1jvadcajnbpn-installkernel.drv'...
> 
> ErroSysErrorvexecuting '/nix/store/g2xbi9c7gxrq8d2gmpmyx39fb8x5wkwb-bash-4.4-p23/bin/bash': Exec format error
> error: --- Error --- nix-daemon
> builder for '/nix/store/ry84gwy7ypqj6qym3k0y1jvadcajnbpn-installkernel.drv' failed with exit code 1; last 2 log lines:
> 
>   ErroSysErrorvexecuting '/nix/store/g2xbi9c7gxrq8d2gmpmyx39fb8x5wkwb-bash-4.4-p23/bin/bash': Exec format error
> error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
> 1 dependencies of derivation '/nix/store/pzdgpi52xf7d1v8jmhnav53axrlq538d-linux-5.9.0-1145-ayufan.drv' failed to build
> $ nix log /nix/store/ry84gwy7ypqj6qym3k0y1jvadcajnbpn-installkernel.drv
> ───────┬──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
>        │ STDIN
> ───────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
>    1   │ ^A
>    2   │ ^E^@^@^@^@^@^@^@Error^@^@^@^@^@^@^@^@^@^@^@^H^@^@^@^@^@^@^@SysError^@^@^@^@^@^@^@^@v^@^@^@^@^@^@^@executing '/nix/store/g2xbi9c7gxrq8d2gmpmyx39fb8x5wkwb-bash-4.4-p23/bin/bash': Exec format error^@^@^@^@^@^@^@^@^@^@^@^@^@^@^@^@^@^@
> ```
By setting `--system …` you are telling Nix that your local machine *is* that system type. What you really want is to pass the correct `system` into the `nixpkgs` invocation so that the derivations will have `system = "aarch64-linux";` while your local machine is still `x86_64-linux` (or whatever). Then the remote builder logic works. `--system` really isn't thought for these kinds of things. **EDIT:** I think `--system` did make sense when `x86_64-linux` and `i688-linux` were common to be used on the same system.

Apply this patch to your nur repo:
```patch
diff --git a/default.nix b/default.nix
index c7aa03f..43819be 100644
--- a/default.nix
+++ b/default.nix
@@ -1,4 +1,4 @@
-{ pkgs ? import <nixpkgs> { } }:
+{ system ? builtins.currentSystem,  pkgs ? import <nixpkgs> { inherit system; } }:
 
 rec {
   bitwarden_rs_ldap = pkgs.callPackage ./pkgs/bitwarden_rs_ldap { };
```
And then build like this: `nix-build -A linux_ayufan_5_6 --argstr system "aarch64-linux"`
