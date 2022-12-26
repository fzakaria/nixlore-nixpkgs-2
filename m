From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.builder: Temporarily disable build
Date: Mon, 26 Dec 2022 01:52:50 +0000
Message-ID: <207776.patch.8b9dc6d71c05@nixpkgs.nixlore.dev>
In-Reply-To: <207776@nixpkgs.nixlore.dev>
References: <207776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207776/commits/8b9dc6d71c057481b052aaed17988e566fc8cc75
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… until we can figure out why it's being rebuilt for seemingly
unrelated changes.

See: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1364760917
---
 nixos/modules/profiles/macos-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 0cbac3bd61fe..380103f30087 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -89,7 +89,7 @@ in
     in
       script.overrideAttrs (old: {
         meta = (old.meta or { }) // {
-          platforms = lib.platforms.darwin;
+          platforms = [];
         };
       });
 
