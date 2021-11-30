From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qemu, runInLinuxVM: fix KVM availability check
Date: Tue, 30 Nov 2021 15:55:53 +0000
Message-ID: <148029.patch.9c3759ddc356@nixpkgs.nixlore.dev>
In-Reply-To: <148029@nixpkgs.nixlore.dev>
References: <148029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148029/commits/9c3759ddc35608024200a46ecd50c1e268fd4b2f
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KVM should only be considered abailable if /dev/kvm exists and
is read-writable by the user that is trying to launch it.

The previous check for existance only had the consequence that
on some Linux distributions running VMs with Nix's QEMU only worked
if KVM was NOT installed.

fixes #124371

(cherry picked from commit 046392279ca41abc36e61a839d4679e40f6e9a3c)
---
 pkgs/applications/virtualization/qemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 776bb7553186..828cf6c31930 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -236,7 +236,7 @@ stdenv.mkDerivation rec {
     if [ -x $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} ]; then
       makeWrapper $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} \
                   $out/bin/qemu-kvm \
-                  --add-flags "\$([ -e /dev/kvm ] && echo -enable-kvm)"
+                  --add-flags "\$([ -r /dev/kvm -a -w /dev/kvm ] && echo -enable-kvm)"
     fi
   '';
 
