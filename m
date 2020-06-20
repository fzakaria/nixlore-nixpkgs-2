From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] apple: add hid_apple.iso_layout=0 kernel param
Date: Sat, 20 Jun 2020 11:10:40 +0000
Message-ID: <91160.patch.e228c7827b5a@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/e228c7827b5ac2b08f07433aa8fbc8f2c41e85a5
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, this makes keyboard behavior match letters printed
on it both on EU and US keyboards.
---
 apple/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/apple/default.nix b/apple/default.nix
index 723732228a9e..a2ee26230aaa 100644
--- a/apple/default.nix
+++ b/apple/default.nix
@@ -1,6 +1,10 @@
 { config, lib, ... }:
 
 {
+  boot.kernelParams = [
+    "hid_apple.iso_layout=0"
+  ];
+
   hardware.facetimehd.enable = lib.mkDefault
     (config.nixpkgs.config.allowUnfree or false);
 
