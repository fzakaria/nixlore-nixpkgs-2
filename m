From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] emacs update-from-overlay: include elpa-devel
Date: Wed, 14 Jun 2023 03:23:08 +0000
Message-ID: <237676.patch.a3f38293dc1b@nixpkgs.nixlore.dev>
In-Reply-To: <237676@nixpkgs.nixlore.dev>
References: <237676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237676/commits/a3f38293dc1bbccf6b1398aac60c67d1705de9b0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7f1412413d5a82742bc0f4d58925f901d6f415c)
---
 .../editors/emacs/elisp-packages/update-from-overlay           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
index 00eb11e62b67..1344bb380c01 100755
--- a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
+++ b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay
@@ -30,14 +30,17 @@ test_packageset(){
 }
 
 download_change "elpa/elpa-generated.nix"
+download_change "elpa/elpa-devel-generated.nix"
 download_change "melpa/recipes-archive-melpa.json"
 download_change "nongnu/nongnu-generated.nix"
 
 test_packageset "nongnuPackages"
 test_packageset "elpaPackages"
+test_packageset "elpaDevelPackages"
 test_packageset "melpaStablePackages"
 test_packageset "melpaPackages"
 
 commit_change "elpa-packages" "elpa-generated.nix"
+commit_change "elpa-devel-packages" "elpa-devel-generated.nix"
 commit_change "melpa-packages" "recipes-archive-melpa.json"
 commit_change "nongnu-packages" "nongnu-generated.nix"
