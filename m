From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Apply suggestions from code review
Date: Tue, 12 Oct 2021 20:34:19 +0000
Message-ID: <141409.patch.7b4301dfdf35@nixpkgs.nixlore.dev>
In-Reply-To: <141409@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409/commits/7b4301dfdf350c126d6c0bf27099b5777cf4990d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/python-modules/slugid/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
index e947a92ca094..6025dc20fe44 100644
--- a/pkgs/development/python-modules/slugid/default.nix
+++ b/pkgs/development/python-modules/slugid/default.nix
@@ -15,9 +15,13 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ tox twine ];
-
+  pythonImportsCheck = [
+    "slugid"
+  ];
+  
+  doCheck = false; # has no tests
   meta = with lib; {
-    description = "Compress UUIDs. a URL-safe base64 UUID encoder for generating 22 character slugs";
+    description = "URL-safe base64 UUID encoder for generating 22 character slugs";
     homepage = "https://github.com/taskcluster/slugid.py";
     license = licenses.mpl20;
     maintainers = with maintainers; [ milahu ];
