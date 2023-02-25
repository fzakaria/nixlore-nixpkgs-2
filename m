From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitea.data-compressed: improve drv name
Date: Sat, 25 Feb 2023 06:24:01 +0000
Message-ID: <218171.patch.f01862e271ca@nixpkgs.nixlore.dev>
In-Reply-To: <218171@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171/commits/f01862e271cac854e8e90eb9c6a273a1035901e0
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`data-compressed` is to undescriptive for a store-path. Same for
forgejo.
---
 pkgs/applications/version-management/forgejo/default.nix | 2 +-
 pkgs/applications/version-management/gitea/default.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index 6127aec2bbe2..88fb7ff7bf5b 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -71,7 +71,7 @@ buildGoModule rec {
   '';
 
   passthru = {
-    data-compressed = runCommand "data-compressed" {
+    data-compressed = runCommand "forgejo-data-compressed" {
       nativeBuildInputs = [ brotli xorg.lndir ];
     } ''
       mkdir $out
diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index cda16784a9f7..045226d7d991 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -66,7 +66,7 @@ buildGoModule rec {
   '';
 
   passthru = {
-    data-compressed = runCommand "data-compressed" {
+    data-compressed = runCommand "gitea-data-compressed" {
       nativeBuildInputs = [ brotli xorg.lndir ];
     } ''
       mkdir $out
