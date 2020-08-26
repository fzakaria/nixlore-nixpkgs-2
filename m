From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: lvm2 extraDependency
Date: Wed, 26 Aug 2020 16:13:03 +0000
Message-ID: <96386.patch.f17c039e077a@nixpkgs.nixlore.dev>
In-Reply-To: <96386@nixpkgs.nixlore.dev>
References: <96386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96386/commits/f17c039e077a18f92660ae94d387e9ffd7872c76
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since f6286dea8881e446f33a9b2faca8db43ec55aa45 stage1 requires lvm2
without udev support, ensure it is available on the test machine so it
isn't built during the test.

Credits to @vcunat.

Fixes #96361
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 50c6af485da2..950430c1a68f 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -308,6 +308,7 @@ let
             docbook_xsl_ns
             libxml2.bin
             libxslt.bin
+            (lvm2.override { udev = null; })
             nixos-artwork.wallpapers.simple-dark-gray-bottom
             ntp
             perlPackages.ListCompare
