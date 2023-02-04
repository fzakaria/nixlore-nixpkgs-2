From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.apache-airflow.updateScript: handle aliased packages better
Date: Sat, 04 Feb 2023 16:02:00 +0000
Message-ID: <214565.patch.8a154f1f4b1d@nixpkgs.nixlore.dev>
In-Reply-To: <214565@nixpkgs.nixlore.dev>
References: <214565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214565/commits/8a154f1f4b1de20ada36fe0cfde7c96862d1d4e5
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while you'd think `allowAliases = false` would do this job for us,
some still seem to slip through. deduplicate packages with the
same outpath before checking for multiple results.

avoid use of `assert` for raising failures as python considers
these statements omittable.
---
 .../apache-airflow/update-providers.py              | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-airflow/update-providers.py b/pkgs/development/python-modules/apache-airflow/update-providers.py
index ed24bdaf01d7..09fa98140c89 100755
--- a/pkgs/development/python-modules/apache-airflow/update-providers.py
+++ b/pkgs/development/python-modules/apache-airflow/update-providers.py
@@ -61,6 +61,7 @@ def dump_packages() -> Dict[str, Dict[str, str]]:
             "--arg",
             "config",
             "{ allowAliases = false; }",
+            "--out-path",
             "--json",
         ]
     )
@@ -93,8 +94,16 @@ def name_to_attr_path(req: str, packages: Dict[str, Dict[str, str]]) -> Optional
             # logging.debug("Checking match for %s with %s", name, package["name"])
             if pattern.match(package["name"]):
                 attr_paths.append(attr_path)
-    # Let's hope there's only one derivation with a matching name
-    assert len(attr_paths) <= 1, f"{req} matches more than one derivation: {attr_paths}"
+
+    # check for existence of more than one matching path, being lenient
+    # for cases where all are aliasing a drv with the same outpath - in
+    # which case just choosing the first one will be fine
+    if len(attr_paths) > 1 and len(set(packages[p]["outputs"]["out"] for p in attr_paths)) > 1:
+        raise ValueError(
+            f"{req} matches more than one derivation: {attr_paths!r}. "
+            "Choose one and add it to PKG_PREFERENCES"
+        )
+
     if attr_paths:
         return attr_paths[0]
     return None
