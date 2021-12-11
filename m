From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3.pkgs.cloudscraper: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:49 +0000
Message-ID: <150251.patch.03c744f0272a@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/03c744f0272a703322a55955fb2937a94017d4ea
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/cloudscraper/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cloudscraper/default.nix b/pkgs/development/python-modules/cloudscraper/default.nix
index cd11aa03f863..e01ea3cec6f1 100644
--- a/pkgs/development/python-modules/cloudscraper/default.nix
+++ b/pkgs/development/python-modules/cloudscraper/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , isPy3k
-, fetchPypi
+, fetchFromGitHub
 , requests
 , requests-toolbelt
 , pyparsing
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   version = "1.2.58";
   disabled = !isPy3k;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1wnzv2k8cm8q1x18r4zg8pcnpm4gsdp82hywwjimp2v2qll918nx";
+  src = fetchFromGitHub {
+     owner = "venomous";
+     repo = "cloudscraper";
+     rev = "1.2.58";
+     sha256 = "18fbp086imabjxly04rrchbf6n6m05bpd150zxbw7z2w3mjnpsqd";
   };
 
   propagatedBuildInputs = [
