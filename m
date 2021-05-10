From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mindforger: install app on darwin
Date: Mon, 10 May 2021 18:18:16 +0000
Message-ID: <122476.patch.48f22f432d5c@nixpkgs.nixlore.dev>
In-Reply-To: <122476@nixpkgs.nixlore.dev>
References: <122476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122476/commits/48f22f432d5c7b328ba6cea01a1b5d640563c4da
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mindforger/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
index e63c7ba3d902..6b93153ec041 100644
--- a/pkgs/applications/editors/mindforger/default.nix
+++ b/pkgs/applications/editors/mindforger/default.nix
@@ -49,6 +49,12 @@ stdenv.mkDerivation rec {
     "CONFIG+=mfwebengine"
   ];
 
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir "$out"/Applications
+    mv app/mindforger.app "$out"/Applications/
+    wrapQtApp "$out"/Applications/mindforger.app/Contents/MacOS/mindforger
+  '';
+
   meta = with lib; {
     description = "Thinking Notebook & Markdown IDE";
     longDescription = ''
