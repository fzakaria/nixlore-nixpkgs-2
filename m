From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ytcc: use yt-dlp
Date: Sat, 30 Oct 2021 00:43:37 +0000
Message-ID: <143784.patch.1840a292ecd2@nixpkgs.nixlore.dev>
In-Reply-To: <143784@nixpkgs.nixlore.dev>
References: <143784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143784/commits/1840a292ecd289802f226c0d6dc5337b38e36800
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ytcc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ytcc/default.nix b/pkgs/tools/networking/ytcc/default.nix
index a3e9195f8a69..fe2999a365f9 100644
--- a/pkgs/tools/networking/ytcc/default.nix
+++ b/pkgs/tools/networking/ytcc/default.nix
@@ -11,6 +11,10 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0xpinilb8rnha35laxq076p6v7hdis6davr9ckm5xycs3m4aj7s8";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py --replace "youtube_dl" "yt_dlp"
+  '';
+
   nativeBuildInputs = [ gettext installShellFiles ];
 
   propagatedBuildInputs = with python3Packages; [
@@ -18,7 +22,7 @@ python3Packages.buildPythonApplication rec {
     feedparser
     lxml
     sqlalchemy
-    youtube-dl
+    yt-dlp
     wcwidth
   ];
 
