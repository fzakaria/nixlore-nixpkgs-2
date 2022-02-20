From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qutebrowser: honor pipewireSupport
Date: Sun, 20 Feb 2022 06:49:31 +0000
Message-ID: <161020.patch.cbae9926c9b1@nixpkgs.nixlore.dev>
In-Reply-To: <161020@nixpkgs.nixlore.dev>
References: <161020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161020/commits/cbae9926c9b1f012baa355592167628bbc92851b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit exposes support for compilation without pipewire,
controlled by the global pipewireSupport argument.  This argument is
understood by other nixpkgs expressions and can be set globally in
~/.config/nixpkgs/config.nix.
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index e92815476676..f0b0d9a40bc9 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -5,6 +5,7 @@
 , withPdfReader      ? true
 , withMediaPlayback  ? true
 , backend            ? "webengine"
+, pipewireSupport    ? stdenv.isLinux
 }:
 
 assert withMediaPlayback -> gst_all_1 != null;
@@ -121,7 +122,7 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
       "''${qtWrapperArgs[@]}"
       --add-flags '--backend ${backend}'
       --set QUTE_QTWEBENGINE_VERSION_OVERRIDE "${lib.getVersion qtwebengine}"
-      ${lib.optionalString (!stdenv.isDarwin && backend == "webengine") ''--prefix LD_LIBRARY_PATH : ${libPath}''}
+      ${lib.optionalString (pipewireSupport && backend == "webengine") ''--prefix LD_LIBRARY_PATH : ${libPath}''}
     )
   '';
 
