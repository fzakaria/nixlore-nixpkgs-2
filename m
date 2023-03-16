From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colima: disable flaky test
Date: Thu, 16 Mar 2023 07:30:05 +0000
Message-ID: <221439.patch.370d17fc7997@nixpkgs.nixlore.dev>
In-Reply-To: <221439@nixpkgs.nixlore.dev>
References: <221439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221439/commits/370d17fc79978f56fccc0ceda699567bf29646e5
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the flaky `Test_extractZones` by excluding the gvproxy package.
---
 pkgs/applications/virtualization/colima/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 47da9a3c7b25..56b91c48cb95 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -37,6 +37,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-bEgC7j8WvCgrJ2Ahye4mfWVEmo6Y/OO64mDIJXvtaiE=";
 
+  # disable flaky Test_extractZones
+  # https://hydra.nixos.org/build/212378003/log
+  excludedPackages = "gvproxy";
+
   CGO_ENABLED = 1;
 
   preConfigure = ''
