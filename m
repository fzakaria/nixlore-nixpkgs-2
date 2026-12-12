From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] funambol: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:19 +0000
Message-ID: <601527.patch.4be3b79dad5d@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/4be3b79dad5dee26d0ddd3f42c2002e12b35c558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/funambol/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fu/funambol/package.nix b/pkgs/by-name/fu/funambol/package.nix
index 08ea16d01d73..077f41d38d01 100644
--- a/pkgs/by-name/fu/funambol/package.nix
+++ b/pkgs/by-name/fu/funambol/package.nix
@@ -19,11 +19,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   postUnpack = ''sourceRoot+="/sdk/cpp/build/autotools"'';
 
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "curl-config --" "${lib.getExe' (lib.getDev curl) "curl-config"} --"
+  '';
+
   propagatedBuildInputs = [
     zlib
     curl
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     unzip
