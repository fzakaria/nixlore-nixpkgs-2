From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvpn3: create symlink in `/var` for state
Date: Sat, 22 Apr 2023 21:12:30 +0000
Message-ID: <227687.patch.65639dcc77cb@nixpkgs.nixlore.dev>
In-Reply-To: <227687@nixpkgs.nixlore.dev>
References: <227687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227687/commits/65639dcc77cb92f96e5cab5850988dac3da75568
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn3/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
index 295055d797d2..7262088ff6d8 100644
--- a/pkgs/tools/networking/openvpn3/default.nix
+++ b/pkgs/tools/networking/openvpn3/default.nix
@@ -54,6 +54,11 @@ stdenv.mkDerivation rec {
     echo "3.git:v${version}:unknown" > openvpn3-core-version
   '';
 
+  postInstall = ''
+    rm -rf $out/var/lib/openvpn3
+    ln -sf /var/lib/openvpn3 $out/var/lib/openvpn3
+  '';
+
   preAutoreconf = ''
     substituteInPlace ./update-version-m4.sh --replace 'VERSION="$(git describe --always --tags)"' "VERSION=v${version}"
     ./update-version-m4.sh
