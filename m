From: "Sameer Hoosen" <tabhooked@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python38Packages.telethon: Patch find_library for libssl
Date: Mon, 07 Sep 2020 11:28:03 +0000
Message-ID: <97349.patch.5f4b7ad06ba6@nixpkgs.nixlore.dev>
In-Reply-To: <97349@nixpkgs.nixlore.dev>
References: <97349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97349/commits/5f4b7ad06ba6cc22591e7b35d540e847d82ac2c5
X-GitHub-Login: udf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Telethon can use libssl to speed up encryption. The `find_library` call fails on NixOS because the environmental variables that get checked are obviously missing so we patch it with a direct path to libssl.

https://github.com/LonamiWebs/Telethon/blob/8330635a725717390e1981848737b8988a419fe1/telethon/crypto/libssl.py#L19
---
 pkgs/development/python-modules/telethon/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index f8c0661f0cd8..c7cd37676d12 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -10,6 +10,11 @@ buildPythonPackage rec {
     sha256 = "1fg12gcg6ca7rjh7m3g48m30cx4aaw5g09855nlyz2sa1kw3gfyq";
   };
 
+  patchPhase = ''
+    substituteInPlace telethon/crypto/libssl.py --replace \
+      "ctypes.util.find_library('ssl')" "'${openssl.out}/lib/libssl.so'"
+  '';
+
   propagatedBuildInputs = [
     async_generator
     rsa
