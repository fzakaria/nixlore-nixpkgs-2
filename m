From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] python3Packages: override version in patched patchelf
Date: Wed, 08 Sep 2021 05:35:23 +0000
Message-ID: <137069.patch.c29885ef82a6@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/c29885ef82a607a0009fe502c6a8ac3f0bc18b70
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 547e93403f96..2829e732ee67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8725,6 +8725,7 @@ in {
     # See https://github.com/NixOS/patchelf/pull/256#issuecomment-915617721.
     # This can be removed once that PR is merged and released.
     patchelf = pkgs.patchelfUnstable.overrideAttrs(old: {
+      version = "unstable+c99745d4";
       src = pkgs.fetchFromGitHub {
         owner = "andrewla";
         repo = "patchelf";
