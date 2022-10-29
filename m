From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_nextcloud25:_enable_by_default_broken_ciphers_for_N?= =?utf-8?q?ixOS_=E2=89=A4_22.11?=
Date: Sat, 29 Oct 2022 14:22:50 +0000
Message-ID: <198470.patch.394d4de8770d@nixpkgs.nixlore.dev>
In-Reply-To: <198470@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470/commits/394d4de8770db0c32c4a01957496d08256cdcaf5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 2a4ca13b473f..43b00f601c49 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -88,7 +88,8 @@ in {
 
     enableBrokenCiphersForSSE = mkOption {
       type = types.bool;
-      default = false;
+      # Workaround can be removed at backport-time for 22.11.
+      default = !(versionOlder stateVersion "22.11");
       description = lib.mdDoc ''
         This option uses OpenSSL PHP extension linked against OpenSSL 1.x rather
         than latest OpenSSL (≥ 3), this is not recommended except if you need
