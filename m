From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] gebaar-libinput: mark broken on x86_64
Date: Mon, 30 May 2022 20:41:28 +0000
Message-ID: <175520.patch.95882fc24ffa@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/95882fc24ffaff3d0ba1a4d19a7b95979e6f3053
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/gebaar-libinput/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/inputmethods/gebaar-libinput/default.nix b/pkgs/tools/inputmethods/gebaar-libinput/default.nix
index 7506493ee7ce..03243aa9e1b6 100644
--- a/pkgs/tools/inputmethods/gebaar-libinput/default.nix
+++ b/pkgs/tools/inputmethods/gebaar-libinput/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libinput zlib ];
 
   meta = with lib; {
+    broken = stdenv.isx86_64;
     description = "Gebaar, A Super Simple WM Independent Touchpad Gesture Daemon for libinput";
     homepage = "https://github.com/Coffee2CodeNL/gebaar-libinput";
     license = licenses.gpl3;
