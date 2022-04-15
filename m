From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/31] SDL: Support pkg-config in sdl.m4
Date: Fri, 15 Apr 2022 20:54:59 +0000
Message-ID: <168830.patch.4a04c544f77b@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/4a04c544f77bcd49922b6f3b66b040599dce9f5d
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport some commits
---
 pkgs/development/libraries/SDL/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
index bfdc5ca16c4d..f77ce7c4c808 100644
--- a/pkgs/development/libraries/SDL/default.nix
+++ b/pkgs/development/libraries/SDL/default.nix
@@ -108,6 +108,17 @@ stdenv.mkDerivation rec {
       url = "https://github.com/libsdl-org/SDL-1.2/commit/7933032ad4d57c24f2230db29f67eb7d21bb5654.patch";
       sha256 = "1by16firaxyr0hjvn35whsgcmq6bl0nwhnpjf75grjzsw9qvwyia";
     })
+    # pkg-config support in in sdl.m4.
+	# Using unofficial mirror because git import issue:
+	# https://github.com/libsdl-org/SDL/issues/5220
+    (fetchpatch {
+	  url = "https://github.com/spurious/SDL-mirror/commit/b8e0d8078eef79701d0a03a2d6e244212a658b5e.patch";
+      sha256 = "1xqx7ib68c2qzrx5rv662hf3pqn2f57xzglgdgp4xdzx3qkv1b6l";
+    })
+    (fetchpatch {
+      url = "https://github.com/spurious/SDL-mirror/commit/c7ec74595965a872d077a0e20377cbdb0c0e694f.patch";
+      sha256 = "0mdf1zpk99qr8ksw6nmlqdv9px4szncpjdam3c702qlab979vlqq";
+    })
   ];
 
   postInstall = ''
