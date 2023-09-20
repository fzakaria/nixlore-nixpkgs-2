From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.hyperpyyaml: fix
Date: Wed, 20 Sep 2023 10:05:04 +0000
Message-ID: <256286.patch.9dcf79c2443a@nixpkgs.nixlore.dev>
In-Reply-To: <256286@nixpkgs.nixlore.dev>
References: <256286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256286/commits/9dcf79c2443a2d1b372802fbe70525e70ba9bab5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyperpyyaml/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
index 4e59a0ce771b..66207b734e45 100644
--- a/pkgs/development/python-modules/hyperpyyaml/default.nix
+++ b/pkgs/development/python-modules/hyperpyyaml/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , pyyaml
 , ruamel-yaml
 , pytestCheckHook
@@ -18,6 +19,15 @@ buildPythonPackage rec {
     hash = "sha256-tC4kLJAY9MVgjWwU2Qu0rPCVDw7CjKVIciRZgYhnR9I=";
   };
 
+  patches = [
+    # This patch is needed to comply with the newer versions of ruamel.yaml.
+    # PR to upstream this change: https://github.com/speechbrain/HyperPyYAML/pull/23
+    (fetchpatch {
+      url = "https://github.com/speechbrain/HyperPyYAML/commit/95c6133686c42764770a77429eab55f6dfe5581c.patch";
+      hash = "sha256-WrHDo17f5pYNXSSqI8t1tlAloYms9oLFup7D2qCKwWw=";
+    })
+  ];
+
   propagatedBuildInputs = [
     pyyaml
     ruamel-yaml
@@ -35,7 +45,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/speechbrain/HyperPyYAML/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ GaetanLepage ];
-    # hyperpyyaml is not compatible with the too new version of `ruaml-yaml`
-    broken = true;
   };
 }
