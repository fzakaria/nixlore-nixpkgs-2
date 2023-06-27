From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh: don't double wrap bin/xonsh
Date: Tue, 27 Jun 2023 22:43:54 +0000
Message-ID: <240211.patch.e66d98f17dee@nixpkgs.nixlore.dev>
In-Reply-To: <240211@nixpkgs.nixlore.dev>
References: <240211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240211/commits/e66d98f17deeb2652e17d8010800adb7c1bba753
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/xonsh/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
index d8dce917120f..faa2ae763088 100644
--- a/pkgs/shells/xonsh/default.nix
+++ b/pkgs/shells/xonsh/default.nix
@@ -39,11 +39,6 @@ python3Packages.buildPythonApplication rec {
     "--prefix PYTHONPATH : ${placeholder "out"}/lib/${python3Packages.python.libPrefix}/site-packages"
   ];
 
-  postInstall = ''
-    wrapProgram $out/bin/xonsh \
-      $makeWrapperArgs
-  '';
-
   disabledTests = [
     # fails on sandbox
     "test_colorize_file"
