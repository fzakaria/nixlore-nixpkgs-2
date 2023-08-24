From: "Adam Rizkalla" <adam@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-wifi-hotspot: remove TKIP usage in create_ap
Date: Thu, 24 Aug 2023 16:20:35 +0000
Message-ID: <251191.patch.931a0544bf5a@nixpkgs.nixlore.dev>
In-Reply-To: <251191@nixpkgs.nixlore.dev>
References: <251191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251191/commits/931a0544bf5ad31b5a56047fd743faf79f9e3c4f
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/linux-wifi-hotspot/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
index 471882ae1b42a..d491eea46ecd1 100644
--- a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
+++ b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
@@ -61,6 +61,13 @@ stdenv.mkDerivation rec {
       --replace "/usr" "$out"
   '';
 
+  # Since TKIP is deprecated in hostapd, we need to modify create_ap to not use it
+  # See: https://github.com/NixOS/nixpkgs/commit/4bec3f204362fa22a0740c8a572ffef3b322596d
+  preBuild = ''
+    substituteInPlace ./src/scripts/create_ap \
+      --replace "wpa_pairwise=TKIP CCMP" "wpa_pairwise=CCMP"
+  '';
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
   ];
