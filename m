From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libbde: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:21:17 +0000
Message-ID: <601524.patch.931996a256fe@nixpkgs.nixlore.dev>
In-Reply-To: <601524@nixpkgs.nixlore.dev>
References: <601524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601524/commits/931996a256fee6199d97ba1d2ecf15f34116283a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbde/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libbde/package.nix b/pkgs/by-name/li/libbde/package.nix
index 337e276d271c..4c8e9c0c0d39 100644
--- a/pkgs/by-name/li/libbde/package.nix
+++ b/pkgs/by-name/li/libbde/package.nix
@@ -19,7 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-La6rzBOfyBIXDn78vXb8GUt8jgQkzsqM38kRZ7t3Fp0=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    python3 # python and python-config in configure
+  ];
 
   buildInputs = [
     ncurses
