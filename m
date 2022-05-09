From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/99] spdlog: fix path in pkg-config file
Date: Mon, 09 May 2022 08:37:46 +0000
Message-ID: <172150.patch.12205dfc2b11@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150/commits/12205dfc2b11c775b55cb8876c5acec2c95bf65b
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spdlog/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
index 5a21af12e33c..1f2d3c933628 100644
--- a/pkgs/development/libraries/spdlog/default.nix
+++ b/pkgs/development/libraries/spdlog/default.nix
@@ -30,6 +30,12 @@ let
         # spdlog <1.4 is header only, no need to split libraries and headers
         ++ lib.optional (lib.versionAtLeast version "1.4") "dev";
 
+      # https://github.com/gabime/spdlog/issues/2380
+      postPatch = lib.optionalString (lib.versionAtLeast version "1.4.1") ''
+        substituteInPlace cmake/spdlog.pc.in \
+          --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
+      '';
+
       postInstall = ''
         mkdir -p $out/share/doc/spdlog
         cp -rv ../example $out/share/doc/spdlog
