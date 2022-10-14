From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SDL: Support pkg-config in sdl.m4
Date: Fri, 14 Oct 2022 14:01:14 +0000
Message-ID: <195981.patch.3376290a7bf6@nixpkgs.nixlore.dev>
In-Reply-To: <195981@nixpkgs.nixlore.dev>
References: <195981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195981/commits/3376290a7bf6091f9422ed0fa2cda873f3923411
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport some commits
---
 pkgs/development/libraries/SDL/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
index 3a2a048a860e..073f4686c1ab 100644
--- a/pkgs/development/libraries/SDL/default.nix
+++ b/pkgs/development/libraries/SDL/default.nix
@@ -109,6 +109,17 @@ stdenv.mkDerivation rec {
       url = "https://github.com/libsdl-org/SDL-1.2/commit/d7e00208738a0bc6af302723fe64908ac35b777b.patch";
       sha256 = "sha256-fuxXsqZW94/C8CKu9LakppCU4zHupj66O2MngQ4BO9o=";
     })
+    # pkg-config support in in sdl.m4.
+	  # Using unofficial mirror because git import issue:
+	  # https://github.com/libsdl-org/SDL/issues/5220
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
