From: "George Macon" <george.macon@gtri.gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plotnine: Propagate runtime inputs
Date: Tue, 31 Jan 2023 14:25:55 +0000
Message-ID: <213789.patch.6bf13e56daa8@nixpkgs.nixlore.dev>
In-Reply-To: <213789@nixpkgs.nixlore.dev>
References: <213789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213789/commits/6bf13e56daa8849b0a37f14596fd69102992a917
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotnine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
index 6f41011e47f6..717f530ef16d 100644
--- a/pkgs/development/python-modules/plotnine/default.nix
+++ b/pkgs/development/python-modules/plotnine/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
       --replace " --cov=plotnine --cov-report=xml" ""
   '';
 
-  buildInputs = [
+  propagatedBuildInputs = [
     matplotlib
     mizani
     pandas
