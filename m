From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-deb: 1.42.2 -> 1.44.0
Date: Wed, 07 Jun 2023 20:06:15 +0000
Message-ID: <236511.patch.c12fc39c0ade@nixpkgs.nixlore.dev>
In-Reply-To: <236511@nixpkgs.nixlore.dev>
References: <236511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236511/commits/c12fc39c0ade8f6e82cfb8eb45d0d94e3c750649
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-deb/default.nix          | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-deb/default.nix b/pkgs/development/tools/rust/cargo-deb/default.nix
index 2cc64a771e11..5451a2ba8172 100644
--- a/pkgs/development/tools/rust/cargo-deb/default.nix
+++ b/pkgs/development/tools/rust/cargo-deb/default.nix
@@ -2,26 +2,37 @@
 , rustPlatform
 , fetchFromGitHub
 , makeWrapper
+, binutils
 , dpkg
 }:
-
+let
+  # cargo-deb expects "strip" and "objcopy" from binutils to be on the PATH.
+  binutilsBinPath = lib.makeBinPath [ binutils ];
+in
 rustPlatform.buildRustPackage rec {
   pname = "cargo-deb";
-  version = "1.42.2";
+  version = "1.44.0";
 
   src = fetchFromGitHub {
     owner = "kornelski";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-s/piZ8sCdBz5zFW9i7xdVrf7dQiMjQp/ixCDjFh5SLc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1gA8r/4VMiBWTU0Q0rlSxANt9oK3nYx/cqq0WxvNNZs=";
   };
 
-  cargoHash = "sha256-4iJghmSXsaijNCvYyrM3dEsqCDk6zeTU92oP5Qs6tOY=";
+  cargoHash = "sha256-Fg0KkAqcjAGFEDaAge4KFAFBBfVSGE6lIoewDcLEFug=";
 
   nativeBuildInputs = [
     makeWrapper
   ];
 
+  preCheck = ''
+    export PATH="${binutilsBinPath}":$PATH
+
+    substituteInPlace tests/command.rs \
+      --replace '"stripped executable should be smaller than debug executable"' '"stripped executable {} should be smaller than debug executable {}", stripped.metadata().unwrap().len(), debug.metadata().unwrap().len()'
+  '';
+
   # This is an FHS specific assert depending on glibc location
   checkFlags = [
     "--skip=dependencies::resolve_test"
@@ -29,7 +40,8 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/cargo-deb \
-      --prefix PATH : ${lib.makeBinPath [ dpkg ]}
+      --prefix PATH : "${lib.makeBinPath [ dpkg ]}" \
+      --prefix PATH : "${binutilsBinPath}"
   '';
 
   meta = with lib; {
