From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] audacious-bare: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:44:40 +0000
Message-ID: <601499.patch.639054666bc9@nixpkgs.nixlore.dev>
In-Reply-To: <601499@nixpkgs.nixlore.dev>
References: <601499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601499/commits/639054666bc9f75529e21d522a1d3f4342e2d6f0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacious-bare/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
index b37430eed1bd..2d6d3fd67b3a 100644
--- a/pkgs/by-name/au/audacious-bare/package.nix
+++ b/pkgs/by-name/au/audacious-bare/package.nix
@@ -4,6 +4,7 @@
   _experimental-update-script-combinators,
   audacious-plugins,
   fetchFromGitHub,
+  gettext,
   meson,
   ninja,
   nix-update-script,
@@ -23,7 +24,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-+WzKbPtY9LuuT8INH4A6fiCoK0Z4RG1drmintQ7Lh5A=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
