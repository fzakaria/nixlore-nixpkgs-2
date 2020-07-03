From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kaggle: add simple check to make sure it's not trivially broken
Date: Fri, 03 Jul 2020 08:55:50 +0000
Message-ID: <92147.patch.e97b8b629c20@nixpkgs.nixlore.dev>
In-Reply-To: <92147@nixpkgs.nixlore.dev>
References: <92147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92147/commits/e97b8b629c208de714674a5074af1aeabbcf256e
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/kaggle/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 7b21f984ceb6..cccd553a31f3 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -36,7 +36,13 @@ buildPythonPackage rec {
   ];
 
   # Tests try to access the network.
-  doCheck = false;
+  checkPhase = ''
+    export HOME="$TMP"
+    mkdir -p "$HOME/.kaggle/"
+    echo '{"username":"foobar","key":"00000000000000000000000000000000"}' > "$HOME/.kaggle/kaggle.json"
+    $out/bin/kaggle --help > /dev/null
+  '';
+  pythonImportsCheck = [ "kaggle" ];
 
   meta = with lib; {
     description = "Official API for https://www.kaggle.com, accessible using a command line tool implemented in Python 3";
@@ -45,4 +51,3 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ cdepillabout ];
   };
 }
-
