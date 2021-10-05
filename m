From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] sublime-music: skip test test_json_load_unload
Date: Tue, 05 Oct 2021 15:22:46 +0000
Message-ID: <140627.patch.78902112512a@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627/commits/78902112512a5d5aa1c96424dd8d5579d384f75c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sublime-music/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
index 5c9250b45e03..3142dd70726a 100644
--- a/pkgs/applications/audio/sublime-music/default.nix
+++ b/pkgs/applications/audio/sublime-music/default.nix
@@ -66,7 +66,10 @@ python3Packages.buildPythonApplication rec {
     pytest
     pytest-cov
   ];
-  checkPhase = "${xvfb-run}/bin/xvfb-run pytest";
+  checkPhase = ''
+    ${xvfb-run}/bin/xvfb-run pytest \
+      -k 'not test_json_load_unload'
+  '';
 
   # Also run the python import check for sanity
   pythonImportsCheck = [ "sublime_music" ];
