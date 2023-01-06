From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: don't fail installPhase on missing makefile
Date: Fri, 06 Jan 2023 01:33:20 +0000
Message-ID: <209255.c1373020790@nixpkgs.nixlore.dev>
In-Reply-To: <209255@nixpkgs.nixlore.dev>
References: <209255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209255#issuecomment-1373020790
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now after applying

```diff
diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index e9b9e4f4b96..3bbbf241cd5 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
         (nixos { environment.noXlibs = true; }).pkgs.hello;
   };
 
+  dontConfigure = true;
+  preBuild = "rm -f Makefile GNUmakefile";
+
   passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
 
   meta = with lib; {
```

the build output will be 
```bash
hello> unpacking sources
hello> unpacking source archive /nix/store/pa10z4ngm0g83kx9mssrqzz30s84vq7k-hello-2.12.1.tar.gz
hello> source root is hello-2.12.1
hello> setting SOURCE_DATE_EPOCH to timestamp 1653865426 of file hello-2.12.1/ChangeLog
hello> patching sources
hello> building
hello> no Makefile or custom buildPhase, doing nothing
hello> running tests
hello> no Makefile or custom checkPhase, doing nothing
hello> installing
hello> no Makefile or custom installPhase, doing nothing
hello> post-installation fixup
hello> strip is /nix/store/g5z37x4jz93np92snfbw3paqam09lhvq-gcc-wrapper-11.3.0/bin/strip
error: builder for '/nix/store/9db9qlrnkvjsflb6h73j43hhs4fp83f1-hello-2.12.1.drv' failed to produce output path for output 'out' at '/nix/store/9db9qlrnkvjsflb6h73j43hhs4fp83f1-hello-2.12.1.drv.chroot/nix/store/0zyr5m2ykl65q62mbgkwj9zs5v1lrymv-hello-2.12.1'
```

if we want a different error message for no out then it should be done outside of the phases
