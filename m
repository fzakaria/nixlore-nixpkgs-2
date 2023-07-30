From: "James Baker" <j.baker@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update docker.nix
Date: Sun, 30 Jul 2023 11:30:09 +0000
Message-ID: <246179.patch.58d8e4150593@nixpkgs.nixlore.dev>
In-Reply-To: <246179@nixpkgs.nixlore.dev>
References: <246179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246179/commits/58d8e4150593431180afa4abf761fa169472ad99
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index bef6038c8efe..58e952712fdc 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -236,7 +236,7 @@ in
       };
 
       assertions = [
-        { assertion = cfg.enableNvidia -> config.hardware.opengl.driSupport32Bit or pkgs.stdenv.system == "aarch64-linux";
+        { assertion = cfg.enableNvidia -> config.hardware.opengl.driSupport32Bit || pkgs.stdenv.isAarch64;
           message = "Option enableNvidia on x86_64 requires 32bit support libraries";
         }];
 
