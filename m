From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libnice: add gupnp-igd-1.6 patch
Date: Sat, 12 Aug 2023 02:44:18 +0000
Message-ID: <248622.patch.b94f7716976b@nixpkgs.nixlore.dev>
In-Reply-To: <248622@nixpkgs.nixlore.dev>
References: <248622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248622/commits/b94f7716976b4f3b33a5c276a58f49accecc43f0
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnice/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libnice/default.nix b/pkgs/development/libraries/libnice/default.nix
index ade70284ba68..800770ba2947 100644
--- a/pkgs/development/libraries/libnice/default.nix
+++ b/pkgs/development/libraries/libnice/default.nix
@@ -36,6 +36,12 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.freedesktop.org/libnice/libnice/commit/d470c4bf4f2449f7842df26ca1ce1efb63452bc6.patch";
       sha256 = "0z74vizf92flfw1m83p7yz824vfykmnm0xbnk748bnnyq186i6mg";
     })
+
+    # GuPNP-IGD 1.6 support
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/libnice/libnice/-/commit/7255d6376fad2c88eaadf1278ee8947181230866.patch";
+      hash = "sha256-1EJED3vcdyEigbWnqkJpLUoQHg9Aes3yDEz6MzVwKRk=";
+    })
   ];
 
   nativeBuildInputs = [
