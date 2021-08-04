From: "TheDelus" <TheDelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.containerd: fails with Exec format error
Date: Wed, 04 Aug 2021 12:42:38 +0000
Message-ID: <131964.c892625160@nixpkgs.nixlore.dev>
In-Reply-To: <131964@nixpkgs.nixlore.dev>
References: <131964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131964#issuecomment-892625160
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here are some more observations:

We can workaround this error by removing the build of man-pages with something like this

```diff
diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
index 0c44805bedd..c3a8f47355c 100644
--- a/pkgs/applications/virtualization/containerd/default.nix
+++ b/pkgs/applications/virtualization/containerd/default.nix
@@ -12,7 +12,7 @@ buildGoModule rec {
   pname = "containerd";
   version = "1.5.4";

-  outputs = [ "out" "man" ];
+  outputs = [ "out" ];

   src = fetchFromGitHub {
     owner = "containerd";
@@ -33,12 +33,11 @@ buildGoModule rec {

   buildPhase = ''
     patchShebangs .
-    make binaries man $buildFlags
+    make binaries $buildFlags
   '';

   installPhase = ''
     install -Dm555 bin/* -t $out/bin
-    installManPage man/*.[1-9]
     installShellCompletion --bash contrib/autocomplete/ctr
     installShellCompletion --zsh --name _ctr contrib/autocomplete/zsh_autocomplete
   '';
```
By removing the `man` target, this pacakge is cross compiling fine for aarch64. But there are still some more issues. When we inspect the executable of `pkgsCross.aarch64-multiplatform.containerd` with `file` the interpreter part looks strange.
```console
$ nix-shell -p pkgsCross.aarch64-multiplatform.containerd file
...
[nix-shell:~]$ file /nix/store/6grmgamc12498z93bdswlm53m2jkdph6-containerd-aarch64-unknown-linux-gnu-1.5.4/bin/containerd
/nix/store/6grmgamc12498z93bdswlm53m2jkdph6-containerd-aarch64-unknown-linux-gnu-1.5.4/bin/containerd: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, Go BuildID=jagW-0GBmNbuoYkX0KKK/lScXLhvO6ukQZXdxrf-r/QxnTRjh8eD0ab-dh8A1p/bQEU2pDbwNZcJuzRGjp9, stripped
```

`interpreter /lib/ld-linux-aarch64.so.1` is definitely not correct. Executing the file on an aarch64 NixOS Linux results in `No such file or directory`.
We tracked that issue down to this commit: ccd81fc0b9044756379222a358d0ac1d5b1d9b7a
When we use an `nixpkgs` checkout earilier than this commit, the strange behavior is gone and the interpreter is set correctly.
We suspect that `buildGoModule` has problems when cross-compiling for aarch64 and linking dynamically.

Our suspicion is supported by that fact that cross-compiling `runc` for aarch64 has the same behavior with the faulty interpreter
```console
$ nix-shell -p pkgsCross.aarch64-multiplatform.runc file
...
[nix-shell:~]$ file /nix/store/j1m1bbb74rcripdhrr7lr70ls2sxwg3k-runc-aarch64-unknown-linux-gnu-1.0.1/bin/.runc-wrapped
/nix/store/j1m1bbb74rcripdhrr7lr70ls2sxwg3k-runc-aarch64-unknown-linux-gnu-1.0.1/bin/.runc-wrapped: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, Go BuildID=eH8KkSw628xbsWkupdw_/AMc-DC8Gk26ZBLqP2cL8/cuiyDGSWbq0P3qQGuAEo/BvCsrMnP32PDIulcRZqq, not stripped
```
Using a checkout earlier than 3326c4bbec9a0e15dac36c0719f0fddfb559cb9a where the `runc` derivation switched to `buildGoModule` resolves the problem as well.

We digged around in [buildGoPackage](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix) and [buildGoModule](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix) and stumbled upon the fact, that in buildGoPackage the `GOARM` variable is set and in buildGoModule the variable is not present. But our knowledge of go is far to limited to come to any conclusions here. However the [documentation of Go for arm ](https://github.com/golang/go/wiki/GoArm) states:
`In cross compilation situations, it is recommended that you always set an appropriate GOARM value along with GOARCH.` 

Maybe @kalbasit or @flokli have some insights here.
