From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/99] openwebrx: fix paths in pkg-config file
Date: Mon, 09 May 2022 08:37:32 +0000
Message-ID: <172150.patch.77a4e90b7e2b@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150/commits/77a4e90b7e2bc5482828a05424c8d653ace4c336
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/openwebrx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
index 928bc4168ebd..1276a52d059f 100644
--- a/pkgs/applications/radio/openwebrx/default.nix
+++ b/pkgs/applications/radio/openwebrx/default.nix
@@ -47,6 +47,13 @@ let
       soapysdr-with-plugins
     ];
 
+    # https://github.com/jketterl/owrx_connector/issues/15
+    postPatch = ''
+      substituteInPlace src/lib/owrx-connector.pc.in \
+        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
+        --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
+    '';
+
     meta = with lib; {
       homepage = "https://github.com/jketterl/owrx_connector";
       description = "A set of connectors that are used by OpenWebRX to interface with SDR hardware";
