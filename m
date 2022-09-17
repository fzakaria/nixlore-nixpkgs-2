From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] axel: add $out/share/doc/axelrc.example
Date: Sat, 17 Sep 2022 03:10:17 +0000
Message-ID: <191599.patch.86025fbdb82f@nixpkgs.nixlore.dev>
In-Reply-To: <191599@nixpkgs.nixlore.dev>
References: <191599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191599/commits/86025fbdb82f7fee1813b5c2a05e271a83432871
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other distros tend to bundle example configuration
---
 pkgs/tools/networking/axel/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/axel/default.nix b/pkgs/tools/networking/axel/default.nix
index eb2b109dbecd..a53f4b70e8f4 100644
--- a/pkgs/tools/networking/axel/default.nix
+++ b/pkgs/tools/networking/axel/default.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "ETCDIR=${placeholder "out"}/etc" ];
 
+  postInstall = ''
+    mkdir -p $out/share/doc
+    cp doc/axelrc.example $out/share/doc/axelrc.example
+  '';
+
   meta = with lib; {
     description = "Console downloading program with some features for parallel connections for faster downloading";
     homepage = "https://github.com/axel-download-accelerator/axel";
