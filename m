From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: use the system's nix version
Date: Mon, 17 Aug 2020 11:33:09 +0000
Message-ID: <95682.patch.267a9d48cf1a@nixpkgs.nixlore.dev>
In-Reply-To: <95682@nixpkgs.nixlore.dev>
References: <95682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95682/commits/267a9d48cf1aa50656d46ed77a823408cbe2c18a
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This guarantees that 'nixos-option' accepts the same nix expressions as
'nix', 'nixos-rebuild' and 'nixos-install'.
---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 1582f0493094..e3936c8eafc1 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -48,7 +48,7 @@ let
   nixos-option =
     if lib.versionAtLeast (lib.getVersion pkgs.nix) "2.4pre"
     then null
-    else pkgs.callPackage ./nixos-option { };
+    else pkgs.callPackage ./nixos-option { nix = config.nix.package; };
 
   nixos-version = makeProg {
     name = "nixos-version";
