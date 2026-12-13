From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mucommander: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:21:08 +0000
Message-ID: <601779.patch.a9031513c70c@nixpkgs.nixlore.dev>
In-Reply-To: <601779@nixpkgs.nixlore.dev>
References: <601779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601779/commits/a9031513c70caad83ffe20ba0c44f9ce3e36d022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mucommander/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mu/mucommander/package.nix b/pkgs/by-name/mu/mucommander/package.nix
index 71995d53328d..f896fcf6cc15 100644
--- a/pkgs/by-name/mu/mucommander/package.nix
+++ b/pkgs/by-name/mu/mucommander/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   gradle_8,
   makeWrapper,
   jdk,
@@ -29,11 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "revision = git.head().id" "revision = '${finalAttrs.version}'"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gradle
     makeWrapper
   ];
 
+  # Shebang of mucommander.sh
+  buildInputs = [ bashNonInteractive ];
+
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
