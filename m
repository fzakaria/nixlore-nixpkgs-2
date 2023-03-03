From: "Aroun" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant: better compatibility with entreprise WiFi networks
Date: Fri, 03 Mar 2023 18:53:06 +0000
Message-ID: <219390.patch.d6059306008f@nixpkgs.nixlore.dev>
In-Reply-To: <219390@nixpkgs.nixlore.dev>
References: <219390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219390/commits/d6059306008f138a11030eaa58334ceea62af695
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop security level to 0 with OpenSSL 3.0 when using TLS 1.0/1.1 patch
from upstream
---
 pkgs/os-specific/linux/wpa_supplicant/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index ba4fe8356ce7..4e0755e286e0 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, openssl, pkg-config, libnl
+{ lib, stdenv, fetchurl, fetchpatch, openssl, pkg-config, libnl
 , nixosTests, wpa_supplicant_gui
 , dbusSupport ? !stdenv.hostPlatform.isStatic, dbus
 , withReadline ? true, readline
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
   patches = [
     # Fix a bug when using two config files
     ./Use-unique-IDs-for-networks-and-credentials.patch
+    # Drop security level to 0 with OpenSSL 3.0 when using TLS 1.0/1.1
+    (fetchpatch {
+            url = "https://w1.fi/cgit/hostap/patch/?id=bc99366f9b960150aa2e369048bbc2218c1d414e";
+            sha256 = "sha256-ESL7OZhVZz+YhDqZSQzRyh8ZX9RmZi2EO8o7aLRODHY=";
+          })
   ] ++ lib.optionals readOnlyModeSSIDs [
     # Allow read-only networks
     ./0001-Implement-read-only-mode-for-ssids.patch
