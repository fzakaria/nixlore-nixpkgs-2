From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: deluge: enable tests
Date: Sun, 20 Dec 2020 15:01:36 +0000
Message-ID: <107259.patch.1c83ccb653ec@nixpkgs.nixlore.dev>
In-Reply-To: <107259@nixpkgs.nixlore.dev>
References: <107259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107259/commits/1c83ccb653ec1c81800c5ee34b5a43c885a2ac82
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #107201
---
 pkgs/applications/networking/p2p/deluge/2/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/deluge/2/default.nix b/pkgs/applications/networking/p2p/deluge/2/default.nix
index 2e9f08ce98a8..12fc800ddc65 100644
--- a/pkgs/applications/networking/p2p/deluge/2/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/2/default.nix
@@ -21,11 +21,13 @@ pythonPackages.buildPythonPackage rec {
   nativeBuildInputs = [ intltool wrapGAppsHook glib ];
 
   checkInputs = with pythonPackages; [
-    pytest /* pytest-twisted */ pytestcov mock
+    pytest pytest-twisted pytestcov mock
     mccabe pylint
   ];
 
-  doCheck = false; # until pytest-twisted is packaged
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
 
   postInstall = ''
      mkdir -p $out/share/applications
