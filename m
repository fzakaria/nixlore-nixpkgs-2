From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-limiter: fix src non-reproducibility
Date: Sun, 02 Oct 2022 15:22:06 +0000
Message-ID: <194086.patch.0ee8ea47248c@nixpkgs.nixlore.dev>
In-Reply-To: <194086@nixpkgs.nixlore.dev>
References: <194086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194086/commits/0ee8ea47248c85592aaf4361bcac761bbc299639
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-limiter/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
index 275b4507fb3b..d0779d936d0f 100644
--- a/pkgs/development/python-modules/flask-limiter/default.nix
+++ b/pkgs/development/python-modules/flask-limiter/default.nix
@@ -24,7 +24,10 @@ buildPythonPackage rec {
     owner = "alisaifee";
     repo = "flask-limiter";
     rev = version;
-    sha256 = "sha256-JjksKwSMWzcslXCs977/Wlq1wDMaACxm8e6Ub+r3wPg=";
+    sha256 = "sha256-M5JKpTTARNSp8jBv/ObqF08YTWcpgHzJMmBq5xDti5E=";
+    # unreproducible git_refnames in flask_limiter/_version.py
+    # https://github.com/NixOS/nixpkgs/issues/84312
+    forceFetchGit = true;
   };
 
   propagatedBuildInputs = [
