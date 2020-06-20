From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] thinkpad: do not enable thinkfan by default
Date: Sat, 20 Jun 2020 11:10:56 +0000
Message-ID: <91160.patch.554629a957f7@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/554629a957f703f4d9382f502c86288a56f3a052
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lenovo/thinkpad/default.nix      | 1 -
 lenovo/thinkpad/x250/default.nix | 7 -------
 2 files changed, 8 deletions(-)

diff --git a/lenovo/thinkpad/default.nix b/lenovo/thinkpad/default.nix
index 52d09bcf9df0..ff22639b4fdc 100644
--- a/lenovo/thinkpad/default.nix
+++ b/lenovo/thinkpad/default.nix
@@ -4,7 +4,6 @@
   imports = [ ../../common/pc/laptop ];
 
   hardware.trackpoint.enable = lib.mkDefault true;
-  services.thinkfan.enable = lib.mkDefault true;
 
   # Fingerprint reader: login and unlock with fingerprint (if you add one with `fprintd-enroll`)
   # services.fprintd.enable = true;
diff --git a/lenovo/thinkpad/x250/default.nix b/lenovo/thinkpad/x250/default.nix
index c88fa787e1c4..870d9a857742 100644
--- a/lenovo/thinkpad/x250/default.nix
+++ b/lenovo/thinkpad/x250/default.nix
@@ -1,13 +1,6 @@
-{ config, lib, pkgs, ... }:
-
 {
   imports = [
     ../.
     ../../../common/cpu/intel
   ];
-
-  # Thinkfan is enabled by thinkpad profile.
-  # However it requires to set a different `sensor` for this hardware, since there is no /proc/acpi/ibm/thermal
-  # Regulation also works fine without thinkfan daemon though.
-  services.thinkfan.enable = lib.mkOverride 900 false;
 }
