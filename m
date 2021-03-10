From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Update pkgs/tools/security/pcsclite/default.nix
Date: Wed, 10 Mar 2021 22:29:28 +0000
Message-ID: <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
In-Reply-To: <115841@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841/commits/2c7f622e4f16385bffd898b6c95e35ac70fc0d2b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index 8c9ba3fcaef8..6dfdd6159cd9 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ python3 ] ++ lib.optionals stdenv.isLinux [
     dbus
+    polkit
     (if stdenv.hostPlatform.isMusl then libusb1 else systemd)
   ] ++ lib.optionals stdenv.isDarwin [ IOKit ];
 
