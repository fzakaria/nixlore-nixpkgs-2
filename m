From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lexicon: 3.3.27 -> 3.4.3
Date: Mon, 05 Oct 2020 20:32:58 +0000
Message-ID: <99659.patch.e8a856c4df0f@nixpkgs.nixlore.dev>
In-Reply-To: <99659@nixpkgs.nixlore.dev>
References: <99659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99659/commits/e8a856c4df0f7ad3f9e6ecb1e5019b8459d1f5ab
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/lexicon/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
index 31f4fec67f54..4f02615b4a2e 100644
--- a/pkgs/tools/admin/lexicon/default.nix
+++ b/pkgs/tools/admin/lexicon/default.nix
@@ -31,15 +31,20 @@ in
 
 buildPythonApplication rec {
   pname = "lexicon";
-  version = "3.3.27";
+  version = "3.4.3";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0i6grrpdwh7axhnsabb0pfjhpd3prc9ji1afivi7q3c0krgvncmc";
+    sha256 = "1ym4gj4xyd69rsc5niilvcb72gys22rjxhj4qd574vyx3ryl34za";
   };
 
+  nativeBuildInputs = [
+    poetry
+  ];
+
   propagatedBuildInputs = [
     beautifulsoup4
     boto3
