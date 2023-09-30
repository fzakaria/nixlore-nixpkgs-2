From: =?utf-8?q?Micha=C5=82_Grygierzec?= <michal.grygierzec@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] replace top level with; use inherit instead
Date: Sat, 30 Sep 2023 14:07:35 +0000
Message-ID: <258199.patch.3f421f615f63@nixpkgs.nixlore.dev>
In-Reply-To: <258199@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199/commits/3f421f615f6337d5e2f6643bf17283b9174a7e6e
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index d401072d54d9..b23a7253e4b2 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -3,10 +3,9 @@
 , pkgs ? import ../.. { inherit system config; }
 }:
 
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
-
 let
+  inherit (import ../lib/testing-python.nix { inherit system pkgs; }) makeTest;
+  inherit (pkgs.lib) optionalString;
   makeHostNameTest = hostName: domain: fqdnOrNull:
     let
       fqdn = hostName + (optionalString (domain != null) ".${domain}");
