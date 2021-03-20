From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eiskaltdcpp: symlink $pname-qt to $pname
Date: Sat, 20 Mar 2021 00:45:54 +0000
Message-ID: <116998.patch.a9935bf10e39@nixpkgs.nixlore.dev>
In-Reply-To: <116998@nixpkgs.nixlore.dev>
References: <116998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116998/commits/a9935bf10e39d5349613d52c92b83abe209d13db
X-GitHub-Login: tehnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to use "nix run nixpkgs#eiskaltdcpp".
---
 pkgs/applications/networking/p2p/eiskaltdcpp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
index aeda3a56ca79..f86eefe668f9 100644
--- a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
+++ b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
@@ -34,6 +34,10 @@ mkDerivation rec {
     "-DWITH_SOUNDS=ON"
   ];
 
+  postInstall = ''
+    ln -s $out/bin/$pname-qt $out/bin/$pname
+  '';
+
   preFixup = ''
     substituteInPlace $out/bin/eiskaltdcpp-cli-jsonrpc \
       --replace "/usr/local" "$out"
