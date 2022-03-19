From: "Matt Christ" <matt@christ.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] brscan5: fix i686 driver patching
Date: Sat, 19 Mar 2022 22:28:49 +0000
Message-ID: <164903.patch.8f720072cbc5@nixpkgs.nixlore.dev>
In-Reply-To: <164903@nixpkgs.nixlore.dev>
References: <164903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164903/commits/8f720072cbc58c764921d9df007ef54cc85cc6c4
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/sane/backends/brscan5/default.nix             | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
index 2e2865dc4bea..7d8bb59cfa6f 100644
--- a/pkgs/applications/graphics/sane/backends/brscan5/default.nix
+++ b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
@@ -43,7 +43,12 @@ stdenv.mkDerivation rec {
 
     # driver is hardcoded to look in /opt/brother/scanner/brscan5/models for model metadata.
     # patch it to look in /etc/opt/brother/scanner/models instead, so nixos environment.etc can make it available
-    printf '/etc/opt/brother/scanner/models\x00' | dd of=opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 bs=1 seek=84632 conv=notrunc
+    if [[ "${stdenv.hostPlatform.system}" == "x86_64-linux" ]]; then
+      printf '/etc/opt/brother/scanner/models\x00' | dd of=opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 bs=1 seek=84632 conv=notrunc
+    fi
+    if [[ "${stdenv.hostPlatform.system}" == "i686-linux" ]]; then
+      printf '/etc/opt/brother/scanner/models\x00' | dd of=opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7 bs=1 seek=77396 conv=notrunc
+    fi
   '';
 
   installPhase = with lib; ''
