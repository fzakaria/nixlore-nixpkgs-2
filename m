From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hwdata: don't make it a fixed-output derivation
Date: Wed, 09 Nov 2022 17:12:26 +0000
Message-ID: <200409.patch.30fce9acb592@nixpkgs.nixlore.dev>
In-Reply-To: <200409@nixpkgs.nixlore.dev>
References: <200409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200409/commits/30fce9acb5923512d7f692e81ccc96001fb4600c
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hwdata was made into a FOD in 53df81926a769c262d39d36186e0fea28cc8ec6c,
which was authored by @volth, who has since been banned from GitHub
together with all their associated PRs and issues.

No information remains as to _why_ it was made into a FOD, so let's
remove it and see what happens.
---
 pkgs/os-specific/linux/hwdata/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hwdata/default.nix b/pkgs/os-specific/linux/hwdata/default.nix
index dd2ceee2d42b..fefcd0d250cd 100644
--- a/pkgs/os-specific/linux/hwdata/default.nix
+++ b/pkgs/os-specific/linux/hwdata/default.nix
@@ -19,9 +19,6 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # this does build machine-specific checks (e.g. enumerates PCI bus)
 
-  outputHashMode = "recursive";
-  outputHash = "sha256-SeaMmojpD4vAel+LE/Ukm1kxc2UeZgy0g1PJUuSD1A0=";
-
   meta = with lib; {
     homepage = "https://github.com/vcrhonek/hwdata";
     description = "Hardware Database, including Monitors, pci.ids, usb.ids, and video cards";
