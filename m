From: "Roman Melnikov" <roman.melnikov@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Fix copr-cli src hash
Date: Mon, 13 Jun 2022 08:22:13 +0000
Message-ID: <177486.patch.1c3c3a364b19@nixpkgs.nixlore.dev>
In-Reply-To: <177486@nixpkgs.nixlore.dev>
References: <177486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177486/commits/1c3c3a364b196b5264c46ed27076dfce9f13c5a1
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/copr-cli/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/copr-cli/default.nix b/pkgs/tools/package-management/copr-cli/default.nix
index 89a0cbd58ce1..00d2fc837879 100644
--- a/pkgs/tools/package-management/copr-cli/default.nix
+++ b/pkgs/tools/package-management/copr-cli/default.nix
@@ -6,21 +6,19 @@ let
     owner = "fedora-copr";
     repo = "copr";
     rev = "copr-cli-1.95-1";
-    sha256 = "0p6mrir6yhp9mi52dicd4j183bjvxlqdh03w57s7l22fcmrhsz26";
+    sha256 = "1qhn1l4ikkf6z391q1n68m9c50h1wvxya4w25pnzryklqz9xfra4";
   };
   python-copr = buildPythonApplication {
     propagatedBuildInputs = with python39Packages;
       [ requests-toolbelt requests marshmallow six munch ];
-    src = common-src;
-    sourceRoot = "./python";
+    src = "${common-src}/python";
     name = "copr";
     version = "1.112";
   };
 in buildPythonApplication rec {
   propagatedBuildInputs = with python39Packages;
     [ requests humanize jinja2 simplejson python-copr ];
-  src = common-src;
-  sourceRoot = "./cli";
+  src = "${common-src}/cli";
   name = "copr-cli";
   version = "1.95-1";
   doCheck = false;
