From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.frigidaire: fix version identifiers
Date: Tue, 11 Apr 2023 09:42:20 +0000
Message-ID: <225720.patch.ba1e506c2506@nixpkgs.nixlore.dev>
In-Reply-To: <225720@nixpkgs.nixlore.dev>
References: <225720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225720/commits/ba1e506c2506632da0ca9b59819920c7ad533bd0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/frigidaire/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/frigidaire/default.nix b/pkgs/development/python-modules/frigidaire/default.nix
index 3887df4664d7..16d871ccd09a 100644
--- a/pkgs/development/python-modules/frigidaire/default.nix
+++ b/pkgs/development/python-modules/frigidaire/default.nix
@@ -23,6 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-U2ixBtigY15RzMNIeUK71uNOndUepK2kE/CTFwl855w=";
   };
 
+  postPatch = ''
+    # https://github.com/bm1549/frigidaire/pull/13
+    substituteInPlace setup.py \
+      --replace "urllib3>==1.26.42" "urllib3" \
+      --replace 'version = "SNAPSHOT"' 'version = "${version}"'
+  '';
+
   propagatedBuildInputs = [
     certifi
     chardet
