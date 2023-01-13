From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.flask-caching: remove unnused postPatch
Date: Fri, 13 Jan 2023 07:39:37 +0000
Message-ID: <210493.patch.fe7cfed92655@nixpkgs.nixlore.dev>
In-Reply-To: <210493@nixpkgs.nixlore.dev>
References: <210493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210493/commits/fe7cfed92655301d88c5ada343b8445a61614ab6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-caching/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/flask-caching/default.nix b/pkgs/development/python-modules/flask-caching/default.nix
index 334851cf0fa6..ef494b638a08 100644
--- a/pkgs/development/python-modules/flask-caching/default.nix
+++ b/pkgs/development/python-modules/flask-caching/default.nix
@@ -20,11 +20,6 @@ buildPythonPackage rec {
     sha256 = "sha256-JLYMVS1ZqWBcwbakLFbNs5qCoo2rRTK77bkiKuVOy04=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "Flask <= 2.1.2" "Flask <= 2.2"
-  '';
-
   propagatedBuildInputs = [
     cachelib
     flask
