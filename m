From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nimbo: 0.2.4 -> 0.3.0
Date: Fri, 01 Sep 2023 14:29:25 +0000
Message-ID: <252789.patch.87c629f19e5e@nixpkgs.nixlore.dev>
In-Reply-To: <252789@nixpkgs.nixlore.dev>
References: <252789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252789/commits/87c629f19e5ee33e24a550aeb300f593ee3e8482
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nimbo/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
index 5ad86eeccd448..e5e673a7a189c 100644
--- a/pkgs/applications/misc/nimbo/default.nix
+++ b/pkgs/applications/misc/nimbo/default.nix
@@ -7,19 +7,22 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nimbo";
-  version = "0.2.4";
+  version = "0.3.0";
   disabled = python3.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "nimbo-sh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1fs28s9ynfxrb4rzba6cmik0kl0q0vkpb4zdappsq62jqf960k24";
+    sha256 = "YC5T02Sw22Uczufbyts8l99oCQW4lPq0gPMRXCoKsvw=";
   };
 
+  # Rich + Colorama are added in `propagatedBuildInputs`
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "awscli>=1.19<2.0" ""
+      --replace "awscli>=1.19<2.0" "" \
+      --replace "colorama==0.4.3" "" \
+      --replace "rich>=10.1.0" ""
   '';
 
   nativeBuildInputs = [ installShellFiles ];
@@ -31,6 +34,8 @@ python3.pkgs.buildPythonApplication rec {
     click
     pyyaml
     pydantic
+    rich
+    colorama
   ];
 
   # nimbo tests require an AWS instance
