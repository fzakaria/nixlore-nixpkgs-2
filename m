From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install extensions on Vieb
Date: Sun, 08 Aug 2021 02:33:48 +0000
Message-ID: <133077.c894733343@nixpkgs.nixlore.dev>
In-Reply-To: <133077@nixpkgs.nixlore.dev>
References: <133077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133077#issuecomment-894733343
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging around and found that problem happens when Vieb tries to unzip the extension. One of Vieb's extensions is the `7z-bin` package, which comes with precompiled `7z` binaries that aren't patched:

```
$ ldd $(nix-store -r $(which vieb))/libexec/vieb/node_modules/7zip-bin/linux/x64/7za
	linux-vdso.so.1 (0x00007ffe387c3000)
	libpthread.so.0 => /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libpthread.so.0 (0x00007fabdcb61000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libm.so.6 (0x00007fabdca1e000)
	libgcc_s.so.1 => /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libgcc_s.so.1 (0x00007fabdca04000)
	libc.so.6 => /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libc.so.6 (0x00007fabdc843000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib64/ld-linux-x86-64.so.2 (0x00007fabdcb84000)
```

Directly executing this executable leads to an error.

I tried patching the nix file myself:

```
diff --git i/pkgs/applications/networking/browsers/vieb/default.nix w/pkgs/applications/networking/browsers/vieb/default.nix
index f97e8d8250e..606253b1e0f 100644
--- i/pkgs/applications/networking/browsers/vieb/default.nix
+++ w/pkgs/applications/networking/browsers/vieb/default.nix
@@ -1,4 +1,4 @@
-{ mkYarnPackage, fetchFromGitHub, electron, makeWrapper, makeDesktopItem, lib }:
+{ mkYarnPackage, fetchFromGitHub, electron, makeWrapper, makeDesktopItem, lib, autoPatchelfHook, stdenv }:
 
 mkYarnPackage rec {
   pname = "vieb";
@@ -16,7 +16,7 @@ mkYarnPackage rec {
   yarnNix = ./yarn.nix;
   yarnFlags = [ "--production" "--offline" ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper autoPatchelfHook stdenv.cc.cc.lib ];
 
   desktopItem = makeDesktopItem {
     name = "vieb";
```

After this, the 7z binary build by the patched derivation was able to execute without problems, but I was still unable to install any extensions in Vieb.
