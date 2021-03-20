From: "Boris Pek" <tehnick-8@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] eiskaltdcpp: install eiskaltdcpp-cli-jsonrpc
Date: Sat, 20 Mar 2021 00:45:53 +0000
Message-ID: <116998.patch.7eddcf01a423@nixpkgs.nixlore.dev>
In-Reply-To: <116998@nixpkgs.nixlore.dev>
References: <116998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116998/commits/7eddcf01a42387d9b43b46791e3a155b278f1fd8
X-GitHub-Login: tehnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/eiskaltdcpp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
index df94a16b8ee5..aeda3a56ca79 100644
--- a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
+++ b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
@@ -27,12 +27,18 @@ mkDerivation rec {
     "-DLUA_SCRIPT=ON"
     "-DPERL_REGEX=ON"
     "-DUSE_ASPELL=ON"
+    "-DUSE_CLI_JSONRPC=ON"
     "-DUSE_MINIUPNP=ON"
     "-DUSE_JS=ON"
     "-DWITH_LUASCRIPTS=ON"
     "-DWITH_SOUNDS=ON"
   ];
 
+  preFixup = ''
+    substituteInPlace $out/bin/eiskaltdcpp-cli-jsonrpc \
+      --replace "/usr/local" "$out"
+  '';
+
   meta = with lib; {
     description = "A cross-platform program that uses the Direct Connect and ADC protocols";
     homepage = "https://github.com/eiskaltdcpp/eiskaltdcpp";
