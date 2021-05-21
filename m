From: "Paul Schyska" <paul@schyska.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/atop: Add defaultText for types.package options
Date: Fri, 21 May 2021 21:19:27 +0000
Message-ID: <123926.patch.9cb76c21ee13@nixpkgs.nixlore.dev>
In-Reply-To: <123926@nixpkgs.nixlore.dev>
References: <123926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123926/commits/9cb76c21ee134b23e72b09d0043e94ab89f83338
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r637205826
---
 nixos/modules/programs/atop.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
index 47597a0a4d4b..b45eb16e3eaf 100644
--- a/nixos/modules/programs/atop.nix
+++ b/nixos/modules/programs/atop.nix
@@ -19,6 +19,7 @@ in
       package = mkOption {
         type = types.package;
         default = pkgs.atop;
+        defaultText = "pkgs.atop";
         description = ''
           Which package to use for Atop.
         '';
@@ -36,6 +37,7 @@ in
         package = mkOption {
           type = types.package;
           default = config.boot.kernelPackages.netatop;
+          defaultText = "config.boot.kernelPackages.netatop";
           description = ''
             Which package to use for netatop.
           '';
