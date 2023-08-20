From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/modules: timetagger: Simplfy package option
Date: Sun, 20 Aug 2023 13:39:18 +0000
Message-ID: <250356.patch.e7b9f8deaf15@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/e7b9f8deaf156b0d08f5b3c210d8fd0f53f4c3cc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/services/web-apps/timetagger.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index a63aa135346e..6b59cf187934 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -7,11 +7,8 @@ in {
     services.timetagger = {
       enable = mkEnableOption (mdDoc "Timetagger");
 
-      package = mkOption {
-        type = types.package;
-        default = pkgs.timetagger;
-        defaultText = literalExpression "pkgs.timetagger";
-        description = mdDoc "Timetagger package to use.";
+      package = mkPackageOptionMD pkgs "Timetagger" {
+        default = ["timetagger"];
       };
 
       user = mkOption {
