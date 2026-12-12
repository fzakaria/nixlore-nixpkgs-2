From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] netproc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:50:45 +0000
Message-ID: <601503.patch.d4f865bf7c16@nixpkgs.nixlore.dev>
In-Reply-To: <601503@nixpkgs.nixlore.dev>
References: <601503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601503/commits/d4f865bf7c167541b5bc9af43fb6022096551073
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netproc/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ne/netproc/package.nix b/pkgs/by-name/ne/netproc/package.nix
index 8a87123b641d..23aafe4d28b1 100644
--- a/pkgs/by-name/ne/netproc/package.nix
+++ b/pkgs/by-name/ne/netproc/package.nix
@@ -17,6 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-EqCyh0WNz7B2B1SFgFQT2MFk8+OVPsy5n3EFt64HJ+E=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "ncursesw6-config" "${lib.getExe' (lib.getDev ncurses) "ncursesw6-config"}"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ ncurses ];
 
   installFlags = [ "prefix=$(out)" ];
