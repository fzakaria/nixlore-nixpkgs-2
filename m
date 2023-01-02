From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Reuse `user` variable
Date: Mon, 02 Jan 2023 16:19:44 +0000
Message-ID: <208772.patch.937bc3407d64@nixpkgs.nixlore.dev>
In-Reply-To: <208772@nixpkgs.nixlore.dev>
References: <208772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208772/commits/937bc3407d64c4f88584a196a18276d8cdfb2fa2
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as suggested by @raphaelr

Co-authored-by: Raphael Robatsch <raphaelr@users.noreply.github.com>
---
 nixos/modules/profiles/macos-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index 902d8ab91887..4a5359582bce 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -60,7 +60,7 @@ in
   };
 
   services = {
-    getty.autologinUser = "builder";
+    getty.autologinUser = user;
 
     openssh = {
       enable = true;
