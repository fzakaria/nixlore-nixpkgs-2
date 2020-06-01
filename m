From: "Soares Chen" <soares.chen@maybevoid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbar: use libintl on darwin
Date: Mon, 01 Jun 2020 11:01:59 +0000
Message-ID: <89298.patch.72135fdddbe3@nixpkgs.nixlore.dev>
In-Reply-To: <89298@nixpkgs.nixlore.dev>
References: <89298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89298/commits/72135fdddbe31e7d61c573324d306cf3cd2b8014
X-GitHub-Login: soareschen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/zbar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index 229d3f3cdbdb..8e5d687d2adc 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -16,6 +16,7 @@
 , dbus
 , enableVideo ? stdenv.isLinux
 , enableDbus ? stdenv.isLinux
+, libintl
 }:
 
 stdenv.mkDerivation rec {
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     imagemagickBig
     libX11
+    libintl
   ] ++ lib.optionals enableDbus [
     dbus
   ] ++ lib.optionals enableVideo [
