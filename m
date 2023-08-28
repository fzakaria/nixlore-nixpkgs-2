From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.flet: nix run support
Date: Mon, 28 Aug 2023 02:08:21 +0000
Message-ID: <251877.patch.edbdcd23d717@nixpkgs.nixlore.dev>
In-Reply-To: <251877@nixpkgs.nixlore.dev>
References: <251877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251877/commits/edbdcd23d717cfcaab101db039dc54efc7bcfc50
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/flet/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index e323b7e59e727..7d39fcf01ad7b 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
       --replace 'watchdog = "^2' 'watchdog = ">=2'
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/flet \
+      --prefix PYTHONPATH : $PYTHONPATH
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
