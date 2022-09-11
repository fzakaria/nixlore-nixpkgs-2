From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-ytmusic: 0.3.5 -> 0.3.7
Date: Sun, 11 Sep 2022 17:47:56 +0000
Message-ID: <190817.patch.eefbc3dad4bc@nixpkgs.nixlore.dev>
In-Reply-To: <190817@nixpkgs.nixlore.dev>
References: <190817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190817/commits/eefbc3dad4bcde46b9c6d3804a6c963a03eb29f1
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/ytmusic.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index 9f393a0e7520..dd2692fb9d78 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -2,19 +2,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mopidy-ytmusic";
-  version = "0.3.5";
+  version = "0.3.7";
 
   src = python3Packages.fetchPypi {
     inherit version;
     pname = "Mopidy-YTMusic";
-    sha256 = "0pncyxfqxvznb9y4ksndbny1yf5mxh4089ak0yz86dp2qi5j99iv";
+    sha256 = "0gqjvi3nfzkqvbdhihzai241p1h5p037bj2475cc93xwzyyqxcrq";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace 'ytmusicapi>=0.20.0,<0.21.0' 'ytmusicapi>=0.20.0'
-  '';
-
   propagatedBuildInputs = [
     mopidy
     python3Packages.ytmusicapi
