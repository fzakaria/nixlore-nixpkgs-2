From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amaranth: patch out use of deprecated jinja2 function
Date: Sat, 14 May 2022 16:44:47 +0000
Message-ID: <173053.patch.b32208c32c58@nixpkgs.nixlore.dev>
In-Reply-To: <173053@nixpkgs.nixlore.dev>
References: <173053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173053/commits/b32208c32c584bdcabc96c9a087419d550bd18b9
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amaranth/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/amaranth/default.nix b/pkgs/development/python-modules/amaranth/default.nix
index 99fe555e3f3d..938b44202b9b 100644
--- a/pkgs/development/python-modules/amaranth/default.nix
+++ b/pkgs/development/python-modules/amaranth/default.nix
@@ -57,6 +57,10 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace "Jinja2~=2.11" "Jinja2>=2.11" \
       --replace "pyvcd~=0.2.2" "pyvcd"
+
+    # jinja2.contextfunction was removed in jinja2 v3.1
+    substituteInPlace amaranth/build/plat.py \
+      --replace "@jinja2.contextfunction" "@jinja2.pass_context"
   '';
 
   pythonImportsCheck = [ "amaranth" ];
