From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundconverter: 4.0.3 -> 4.0.4
Date: Fri, 06 Oct 2023 07:35:33 +0000
Message-ID: <259343.patch.d06891f887c5@nixpkgs.nixlore.dev>
In-Reply-To: <259343@nixpkgs.nixlore.dev>
References: <259343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259343/commits/d06891f887c56a4249d0eaa9b6749c021b8348f5
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kassoulet/soundconverter/releases/tag/4.0.4

Resolves: https://github.com/NixOS/nixpkgs/issues/259338

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 pkgs/applications/audio/soundconverter/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
index e2e5094e8452..5ba1ae611a20 100644
--- a/pkgs/applications/audio/soundconverter/default.nix
+++ b/pkgs/applications/audio/soundconverter/default.nix
@@ -7,11 +7,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "soundconverter";
-  version = "4.0.3";
+  version = "4.0.4";
 
   src = fetchurl {
     url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "sha256-hzIG/4LD3705erPYvXb7uoRwF9LtKKIKB3jrhpYMsZ0=";
+    hash = "sha256-15TeNxFQzE6pzADuBN8jEzpPPna4pt0x4GXsaxi0gr4=";
   };
 
   buildInputs = [
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication rec {
     # FIXME: Fails due to weird Gio.file_parse_name() behavior.
     sed -i '49 a\    @unittest.skip("Gio.file_parse_name issues")' tests/testcases/names.py
   '' + lib.optionalString (!faacSupport) ''
-    substituteInPlace tests/testcases/integration.py --replace \
+    substituteInPlace tests/testcases/gui_integration.py --replace \
       "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
       "for encoder in ['fdkaacenc', 'avenc_aac']:"
   '';
@@ -67,6 +67,10 @@ python3Packages.buildPythonApplication rec {
     runHook postCheck
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/soundconverter --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
   # Necessary to set GDK_PIXBUF_MODULE_FILE.
   strictDeps = false;
 
