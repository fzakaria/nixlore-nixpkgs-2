From: "sandydoo" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] datadog-integrations-core: add missing modules and dependencies
Date: Fri, 28 Apr 2023 08:56:04 +0000
Message-ID: <228684.patch.08ecc7a8d924@nixpkgs.nixlore.dev>
In-Reply-To: <228684@nixpkgs.nixlore.dev>
References: <228684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228684/commits/08ecc7a8d9249397aeefab16f01205ba6d4008a2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22480044f195fc44ebfdceb5eab9a00f605895cd)
---
 .../networking/dd-agent/integrations-core.nix     | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
index ca1ffa3f2559..8e0ed84e8a06 100644
--- a/pkgs/tools/networking/dd-agent/integrations-core.nix
+++ b/pkgs/tools/networking/dd-agent/integrations-core.nix
@@ -59,7 +59,16 @@ let
   datadog_checks_base = buildIntegration {
     pname = "checks-base";
     sourceRoot = "datadog_checks_base";
+
+    # Make setuptools build the 'base' and 'checks' modules.
+    postPatch = ''
+      substituteInPlace setup.py \
+        --replace "from setuptools import setup" "from setuptools import find_packages, setup" \
+        --replace "packages=['datadog_checks']" "packages=find_packages()"
+    '';
+
     propagatedBuildInputs = with python.pkgs; [
+      binary
       cachetools
       cryptography
       immutables
@@ -76,6 +85,12 @@ let
       uptime
       wrapt
     ];
+
+    pythonImportsCheck = [
+      "datadog_checks.base"
+      "datadog_checks.base.checks"
+      "datadog_checks.checks"
+    ];
   };
 
   # Default integrations that should be built:
