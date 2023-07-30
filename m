From: "James Baker" <j.baker@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Do not assert 32 bit libraries available on ARM
Date: Sun, 30 Jul 2023 11:30:08 +0000
Message-ID: <246179.patch.1a091bd60d90@nixpkgs.nixlore.dev>
In-Reply-To: <246179@nixpkgs.nixlore.dev>
References: <246179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246179/commits/1a091bd60d903421a923261532d8011a8b4eb52d
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 20f47a76c87b..bef6038c8efe 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -236,8 +236,8 @@ in
       };
 
       assertions = [
-        { assertion = cfg.enableNvidia -> config.hardware.opengl.driSupport32Bit or false;
-          message = "Option enableNvidia requires 32bit support libraries";
+        { assertion = cfg.enableNvidia -> config.hardware.opengl.driSupport32Bit or pkgs.stdenv.system == "aarch64-linux";
+          message = "Option enableNvidia on x86_64 requires 32bit support libraries";
         }];
 
       virtualisation.docker.daemon.settings = {
