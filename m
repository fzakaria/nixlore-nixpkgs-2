From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3: make mistune2 the new default and mark failing builds as broken
Date: Mon, 22 Aug 2022 09:17:56 +0000
Message-ID: <187839.patch.6d2066aab715@nixpkgs.nixlore.dev>
In-Reply-To: <187839@nixpkgs.nixlore.dev>
References: <187839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187839/commits/6d2066aab715aae5e766903d47354070f84db114
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a big loss because these would evaluate anyways before.
---
 pkgs/development/python-modules/karton-dashboard/default.nix | 1 +
 pkgs/development/python-modules/lektor/default.nix           | 1 +
 pkgs/development/python-modules/m2r/default.nix              | 1 +
 pkgs/development/python-modules/mistune/default.nix          | 2 +-
 pkgs/development/python-modules/mrkd/default.nix             | 1 +
 pkgs/development/python-modules/schema-salad/default.nix     | 1 +
 6 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/karton-dashboard/default.nix b/pkgs/development/python-modules/karton-dashboard/default.nix
index 5b67123ee278..89664f6da8e6 100644
--- a/pkgs/development/python-modules/karton-dashboard/default.nix
+++ b/pkgs/development/python-modules/karton-dashboard/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/CERT-Polska/karton-dashboard";
     license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ fab ];
+    broken = versionAtLeast mistune.version "2";
   };
 }
diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
index 0c0c5c108a46..fa8e12dfc9c6 100644
--- a/pkgs/development/python-modules/lektor/default.nix
+++ b/pkgs/development/python-modules/lektor/default.nix
@@ -79,5 +79,6 @@ buildPythonPackage rec {
     homepage = "https://www.getlektor.com/";
     license = licenses.bsd0;
     maintainers = with maintainers; [ costrouc ];
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/m2r/default.nix b/pkgs/development/python-modules/m2r/default.nix
index fd1483826177..147d41e166b4 100644
--- a/pkgs/development/python-modules/m2r/default.nix
+++ b/pkgs/development/python-modules/m2r/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     description = "Markdown to reStructuredText converter";
     license = licenses.mit;
     maintainers = with maintainers; [ SuperSandro2000 ];
+    broken = versionAtLeast mistune.version "2";
   };
 }
diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
index 515844443f12..97787b1ba315 100644
--- a/pkgs/development/python-modules/mistune/default.nix
+++ b/pkgs/development/python-modules/mistune/default.nix
@@ -11,5 +11,5 @@ self: rec {
     sha256 = "sha256-nuCmYFPiJnq6dyxx4GiR+o8a9tSwHV6E4me0Vw1NmAg=";
     format = "pyproject";
   };
-  mistune = mistune_0_8;
+  mistune = mistune_2_0;
 }
diff --git a/pkgs/development/python-modules/mrkd/default.nix b/pkgs/development/python-modules/mrkd/default.nix
index 22cd93910d6b..a33c1639e7ac 100644
--- a/pkgs/development/python-modules/mrkd/default.nix
+++ b/pkgs/development/python-modules/mrkd/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Write man pages using Markdown, and convert them to Roff or HTML";
     homepage = "https://github.com/refi64/mrkd";
     license = licenses.bsd2;
+    broken = versionAtLeast mistune.version "2";
   };
 }
diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index 995c7e206faf..3bf2fc36a696 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -53,5 +53,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/common-workflow-language/schema_salad";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ veprbl ];
+    broken = true;
   };
 }
