From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools: add update script
Date: Tue, 14 Feb 2023 14:40:35 +0000
Message-ID: <216318.patch.79d09b9e5b62@nixpkgs.nixlore.dev>
In-Reply-To: <216318@nixpkgs.nixlore.dev>
References: <216318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216318/commits/79d09b9e5b622886506cd6c268f28f844afcf2a0
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index b060c6290493..93b5602dcb15 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -34,6 +34,7 @@
 , which
 , libdrm
 , udev
+, nix-update-script
 , util-linux
 , xmlsec
 , withX ? true
@@ -135,6 +136,10 @@ stdenv.mkDerivation rec {
     substituteInPlace "$out/lib/udev/rules.d/99-vmware-scsi-udev.rules" --replace "/bin/sh" "${bash}/bin/sh"
   '';
 
+  passthru = {
+    updateScript = nix-update-script {};
+  };
+
   meta = with lib; {
     homepage = "https://github.com/vmware/open-vm-tools";
     changelog = "https://github.com/vmware/open-vm-tools/releases/tag/stable-${version}";
