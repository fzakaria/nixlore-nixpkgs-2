From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] cleanup from github suggestions
Date: Sun, 30 May 2021 23:15:02 +0000
Message-ID: <125004.patch.47c2be0ad02b@nixpkgs.nixlore.dev>
In-Reply-To: <125004@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004/commits/47c2be0ad02b8a73bfd9c7e892fd7d3f3cfcff7d
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 174052b9aecb..e45eda3326a1 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -16,8 +16,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
     echo 'HAVE_SANDBOX_INIT=0' > configure.local
-  ''
-    "echo 'HAVE_SANDBOX_INIT=0' > configure.local";
+  '';
 
   configurePhase = ''
     runHook preConfigure
@@ -39,7 +38,7 @@ stdenv.mkDerivation rec {
   installCheckPhase = ''
     runHook preInstallCheck
     echo '# TEST' > test.md
-    lowdown test.md
+    $out/bin/lowdown test.md
     runHook postInstallCheck
   '';
 
