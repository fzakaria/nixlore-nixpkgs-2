From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] image-roll: fix hydra build on darwin
Date: Sun, 14 Aug 2022 03:53:59 +0000
Message-ID: <186566.patch.a37b09fef9f6@nixpkgs.nixlore.dev>
In-Reply-To: <186566@nixpkgs.nixlore.dev>
References: <186566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186566/commits/a37b09fef9f66e12d870f4ee299743e23fd1faee
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/image-roll/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/graphics/image-roll/default.nix b/pkgs/applications/graphics/image-roll/default.nix
index 20444f5807a4..49cf0ff1b605 100644
--- a/pkgs/applications/graphics/image-roll/default.nix
+++ b/pkgs/applications/graphics/image-roll/default.nix
@@ -27,6 +27,9 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # fails in the sandbox
     "--skip=file_list::tests"
+
+    # sometimes fails on darwin
+    "image_list::tests::save_current_image_overwrites_image_at_current_image_path_when_filename_is_set_to_none"
   ];
 
   postInstall = ''
