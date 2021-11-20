From: "Shikanime Deva" <deva.shikanime@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.dbt: add dbt cli test
Date: Sat, 20 Nov 2021 15:56:32 +0000
Message-ID: <146767.patch.45fd111f696f@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767/commits/45fd111f696f95af6a9b7a8cb315e37cf63891b1
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-core/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 33fab3795791..d770cb41a33d 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -51,6 +51,10 @@ buildPythonPackage rec {
       --replace "Jinja2==2.11.3" "Jinja2>=2.11.3"
   '';
 
+  checkPhase = ''
+    $out/bin/dbt --help > /dev/null
+  '';
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-kL3gHQeLHWc9xJC53v/wfn87cCuSDGX+rm+yfgfOc9I=";
