From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake.setupHook: define shareDocName
Date: Thu, 16 Jul 2020 02:38:14 +0000
Message-ID: <93166.c659122012@nixpkgs.nixlore.dev>
In-Reply-To: <93166@nixpkgs.nixlore.dev>
References: <93166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93166#issuecomment-659122012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried this on a CMake project and it worked to get the project name: cmake --system-information | grep '^CMAKE_PROJECT_NAME:STATIC=' | cut -d = -f 2- Maybe we can avoid the parser?

I tried `--system-information` too and it does not seem to work for me with transmission package.

Neither in `preConfigure` or `postConfigure`
```patch
diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index d59cdff34fd..e77449997fc 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -70,6 +70,12 @@ in stdenv.mkDerivation {
   ++ lib.optionals stdenv.isLinux [ inotify-tools ]
   ;
 
+  preConfigure = ''
+    echo "5555555555555555555555555555555555555555555"
+    cmake --system-information | grep '^CMAKE_PROJECT_NAME:STATIC=' | cut -d = -f 2-
+    die
+  '';
+
   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework CoreFoundation";
 
   # Reduce the risk of collisions
```
```patch
diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index d59cdff34fd..e3c0f502ef0 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -70,6 +70,14 @@ in stdenv.mkDerivation {
   ++ lib.optionals stdenv.isLinux [ inotify-tools ]
   ;
 
+  postConfigure = ''
+    pushd ..
+    echo "5555555555555555555555555555555555555555555"
+    cmake --system-information
+    popd
+    die
+  '';
+
   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework CoreFoundation";
 
   # Reduce the risk of collisions
```
> The reverts should probably be after the fix. :)

Thanks for spotting that. Fixed.
