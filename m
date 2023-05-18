From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system/boot/kexec: enable prepare-kexec at startup
Date: Thu, 18 May 2023 17:14:01 +0000
Message-ID: <232660.patch.4286dfb955cb@nixpkgs.nixlore.dev>
In-Reply-To: <232660@nixpkgs.nixlore.dev>
References: <232660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232660/commits/4286dfb955cbaf8943c8f38a427aed1808e52671
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kexec.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kexec.nix b/nixos/modules/system/boot/kexec.nix
index 02c2713ede11..22dc29dac08f 100644
--- a/nixos/modules/system/boot/kexec.nix
+++ b/nixos/modules/system/boot/kexec.nix
@@ -6,7 +6,10 @@
 
     systemd.services.prepare-kexec =
       { description = "Preparation for kexec";
-        wantedBy = [ "kexec.target" ];
+        # It has to be enabled in some boot scenarios (see https://github.com/nix-community/lanzaboote/issues/143).
+        # This restores the ability to load the proper kernel and initrd
+        # for systemctl kexec.
+        wantedBy = [ "kexec.target" "multi-user.target" ];
         before = [ "systemd-kexec.service" ];
         unitConfig.DefaultDependencies = false;
         serviceConfig.Type = "oneshot";
