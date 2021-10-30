From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpi-client: fix build
Date: Sat, 30 Oct 2021 20:30:01 +0000
Message-ID: <143894.patch.fe2830036621@nixpkgs.nixlore.dev>
In-Reply-To: <143894@nixpkgs.nixlore.dev>
References: <143894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143894/commits/fe2830036621bff58ed0becc6261e66f72987817
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has already patched this, but haven't done a release yet.
https://github.com/devpi/devpi/commit/185072fcc6f927232cd4bc12b55b9bdbf4b72968
---
 pkgs/development/tools/devpi-client/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
index 5ac113fda3e0..dcc3f38b995e 100644
--- a/pkgs/development/tools/devpi-client/default.nix
+++ b/pkgs/development/tools/devpi-client/default.nix
@@ -32,6 +32,12 @@ buildPythonApplication rec {
     sha256 = "24ac6d94108996efad4ff5185dabb1e5120ae238134b8175d6de2ca9e766cd92";
   };
 
+  postPatch = ''
+    # can be removed after 5.2.2, updated upstream
+    substituteInPlace setup.py \
+      --replace "pluggy>=0.6.0,<1.0" "pluggy"
+  '';
+
   buildInputs = [ glibcLocales ];
 
   propagatedBuildInputs = [ py devpi-common pluggy setuptools check-manifest pkginfo ];
