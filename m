From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armTrustedFirmwareTools: fix build
Date: Thu, 16 Feb 2023 19:50:56 +0000
Message-ID: <216685.patch.f4ebc0e5ca51@nixpkgs.nixlore.dev>
In-Reply-To: <216685@nixpkgs.nixlore.dev>
References: <216685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216685/commits/f4ebc0e5ca51d072decc638305a2119ab618e702
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sptool used to be written in C, but got converted to python.
The filename change broke the installPhase.
https://trustedfirmware-a.readthedocs.io/en/latest/change-log.html#id2
---
 pkgs/misc/arm-trusted-firmware/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 23a2f707c6b3..4f36bb85a934 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -89,12 +89,12 @@ in {
   armTrustedFirmwareTools = buildArmTrustedFirmware rec {
     extraMakeFlags = [
       "HOSTCC=${stdenv.cc.targetPrefix}gcc"
-      "fiptool" "certtool" "sptool"
+      "fiptool" "certtool"
     ];
     filesToInstall = [
       "tools/fiptool/fiptool"
       "tools/cert_create/cert_create"
-      "tools/sptool/sptool"
+      "tools/sptool/sptool.py"
     ];
     postInstall = ''
       mkdir -p "$out/bin"
