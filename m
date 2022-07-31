From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 31 Jul 2022 10:21:18 +0000
Message-ID: <176819.c1200395098@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1200395098
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Released 1.6.1.
```diff
diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
index da7edfa9e42..483176258f4 100644
--- a/pkgs/tools/misc/fastfetch/default.nix
+++ b/pkgs/tools/misc/fastfetch/default.nix
@@ -31,13 +31,13 @@

 stdenv.mkDerivation rec {
   pname = "fastfetch";
-  version = "1.5.6";
+  version = "1.6.1";

   src = fetchFromGitHub {
     owner = "LinusDierheimer";
     repo = pname;
     rev = version;
-    hash = "sha256-OsK78irfO9r6pSEmlN6mFoKhQZgBqIYO8syj5AHH4IE=";
+    hash = "sha256-cWnGKBEnmioS6E/Ug2iRa7S/MpOp1cM3D31DKc/Heys=";
   };

   nativeBuildInputs = [ cmake makeWrapper pkg-config ];
@@ -66,6 +66,10 @@ stdenv.mkDerivation rec {

   LD_LIBRARY_PATH = lib.makeLibraryPath runtimeDependencies;

+  cmakeFlags = [
+    "-DCMAKE_INSTALL_SYSCONFDIR=${builtins.placeholder "out"}/etc"
+  ];
+
   postInstall = ''
     wrapProgram $out/bin/fastfetch --prefix LD_LIBRARY_PATH : "${LD_LIBRARY_PATH}"
     wrapProgram $out/bin/flashfetch --prefix LD_LIBRARY_PATH : "${LD_LIBRARY_PATH}"

```
