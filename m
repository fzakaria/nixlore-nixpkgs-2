From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/phosh: Enable OpenGL by default
Date: Tue, 01 Jun 2021 20:07:33 +0000
Message-ID: <125281.patch.544bf2c29b76@nixpkgs.nixlore.dev>
In-Reply-To: <125281@nixpkgs.nixlore.dev>
References: <125281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125281/commits/544bf2c29b7634a7f62a92213e53852536c38abb
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/phosh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/phosh.nix b/nixos/modules/programs/phosh.nix
index ad954a3b2c82..cba3f73768ec 100644
--- a/nixos/modules/programs/phosh.nix
+++ b/nixos/modules/programs/phosh.nix
@@ -149,6 +149,8 @@ in {
 
     security.pam.services.phosh = {};
 
+    hardware.opengl.enable = mkDefault true;
+
     services.gnome.core-shell.enable = true;
     services.gnome.core-os-services.enable = true;
     services.xserver.displayManager.sessionPackages = [ pkgs.phosh ];
