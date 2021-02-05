From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: fixed darkmode for new qt versions
Date: Fri, 05 Feb 2021 16:35:58 +0000
Message-ID: <112047.patch.1e62f4a621c8@nixpkgs.nixlore.dev>
In-Reply-To: <112047@nixpkgs.nixlore.dev>
References: <112047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112047/commits/1e62f4a621c86a4aefd6d4dcb41841a8932f7e2f
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This environment variable is ment as a workaround if QtWebEngine has
been updated but PyQtWebEngine hasn't.
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index b1235fe2d8f2..5acc64bcf04d 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -29,6 +29,8 @@ let
      Valid choices are qtwebengine (recommended) or qtwebkit.
    '';
 
+  qtVersion = with lib.versions; "qt_${major qtbase.version}${minor qtbase.version}_${patch qtbase.version}";
+
 in mkDerivationWith python3Packages.buildPythonApplication rec {
   pname = "qutebrowser";
   version = "2.0.2";
@@ -113,6 +115,7 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
     wrapProgram $out/bin/qutebrowser \
       "''${gappsWrapperArgs[@]}" \
       "''${qtWrapperArgs[@]}" \
+      --prefix QUTE_DARKMODE_VARIANT : ${qtVersion} \
       --add-flags '--backend ${backend}'
   '';
 
