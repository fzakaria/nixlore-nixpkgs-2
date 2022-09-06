From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.flufl_i18n: add meta
Date: Tue, 06 Sep 2022 19:11:26 +0000
Message-ID: <190040.patch.bbe6864ab08e@nixpkgs.nixlore.dev>
In-Reply-To: <190040@nixpkgs.nixlore.dev>
References: <190040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190040/commits/bbe6864ab08e5648d31d2050859bf7123bcd521c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flufl/i18n.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flufl/i18n.nix b/pkgs/development/python-modules/flufl/i18n.nix
index 487502cd61b1..541abe453a0e 100644
--- a/pkgs/development/python-modules/flufl/i18n.nix
+++ b/pkgs/development/python-modules/flufl/i18n.nix
@@ -1,4 +1,6 @@
-{ buildPythonPackage, fetchPypi
+{ lib
+, buildPythonPackage
+, fetchPypi
 , atpublic
 , pdm-pep517
 }:
@@ -19,4 +21,12 @@ buildPythonPackage rec {
     inherit pname version;
     sha256 = "sha256-wKz6aggkJ9YBJ+o75XjC4Ddnn+Zi9hlYDnliwTc7DNs=";
   };
+
+  meta = with lib; {
+    description = "A high level API for internationalizing Python libraries and applications";
+    homepage = "https://gitlab.com/warsaw/flufl.i18n";
+    changelog = "https://gitlab.com/warsaw/flufl.i18n/-/raw/${version}/docs/NEWS.rst";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
 }
