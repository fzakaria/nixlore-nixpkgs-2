From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipr: fix build
Date: Sat, 06 Nov 2021 14:04:52 +0000
Message-ID: <144884.patch.d04fd6c03e61@nixpkgs.nixlore.dev>
In-Reply-To: <144884@nixpkgs.nixlore.dev>
References: <144884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144884/commits/d04fd6c03e61b4d314084dcfe8ce50ec92f1576c
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pipr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pipr/default.nix b/pkgs/applications/misc/pipr/default.nix
index 96627f5cccb5..84e9797796b1 100644
--- a/pkgs/applications/misc/pipr/default.nix
+++ b/pkgs/applications/misc/pipr/default.nix
@@ -1,11 +1,11 @@
 { lib
 , fetchFromGitHub
-, rustPlatform
+, rustPackages_1_45
 , bubblewrap
 , makeWrapper
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPackages_1_45.rustPlatform.buildRustPackage rec {
   pname = "pipr";
   version = "0.0.15";
 
