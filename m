From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/stdenv/generic/check-meta.nix
Date: Tue, 23 Feb 2021 14:38:35 +0000
Message-ID: <114127.patch.218c27033b3d@nixpkgs.nixlore.dev>
In-Reply-To: <114127@nixpkgs.nixlore.dev>
References: <114127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114127/commits/218c27033b3d8cafb1d5b21d23cfa1629e642c7d
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Graham Christensen <graham@grahamc.com>
---
 pkgs/stdenv/generic/check-meta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index aebca0789c03..7fa7f2305e84 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -16,8 +16,8 @@ let
   allowUnfree = config.allowUnfree or false
     || builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1";
 
-  allowlist = config.allowlistedLicenses or [];
-  blocklist = config.blocklistedLicenses or [];
+  allowlist = config.allowlistedLicenses or config.whitelistedLicenses or [];
+  blocklist = config.blocklistedLicenses or config.blacklistedLicenses or [];
 
   onlyLicenses = list:
     lib.lists.all (license:
