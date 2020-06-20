From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] apple/macbook-air/6: add acpi_osi= kernel param
Date: Sat, 20 Jun 2020 11:11:07 +0000
Message-ID: <91160.patch.b65efccd5452@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/b65efccd54525139df7d6a551e921c5c1992a27f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 apple/macbook-air/6/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/apple/macbook-air/6/default.nix b/apple/macbook-air/6/default.nix
index 9588b3061382..35fe8320478e 100644
--- a/apple/macbook-air/6/default.nix
+++ b/apple/macbook-air/6/default.nix
@@ -6,6 +6,9 @@
   boot = {
     extraModulePackages = with config.boot.kernelPackages; [ mba6x_bl ];
     kernelModules = [ "mba6x_bl" ];
+
+    # Divides power consumption by two.
+    kernelParams = [ "acpi_osi=" ];
   };
 
   services.xserver.deviceSection = lib.mkDefault ''
