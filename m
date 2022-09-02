From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.cagebreak: fix by enabling udisks2
Date: Fri, 02 Sep 2022 08:48:35 +0000
Message-ID: <189415.patch.c5ebec7ee423@nixpkgs.nixlore.dev>
In-Reply-To: <189415@nixpkgs.nixlore.dev>
References: <189415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189415/commits/c5ebec7ee4231456bdeb87648ea0bc4df654aea8
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test was broken when services.udisks2.enable's default was
changed to false.

Fixes: f7637100655 ("nixos/udisks2: don't enable by default")
---
 nixos/tests/cagebreak.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
index 1dcc910f9744..799535eecef6 100644
--- a/nixos/tests/cagebreak.nix
+++ b/nixos/tests/cagebreak.nix
@@ -33,6 +33,7 @@ in
 
     hardware.opengl.enable = true;
     programs.xwayland.enable = true;
+    services.udisks2.enable = true;
     environment.systemPackages = [ pkgs.cagebreak pkgs.wayland-utils ];
 
     # Need to switch to a different GPU driver than the default one (-vga std) so that Cagebreak can launch:
