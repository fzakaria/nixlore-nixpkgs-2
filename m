From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] nix-required-mounts: fix: add missing metadata
Date: Wed, 20 Sep 2023 04:16:31 +0000
Message-ID: <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230/commits/6a0f2aedc14d38cc2ad184f6c9a448729de8f8a5
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-required-mounts/main.py   | 135 ------------------
 .../nix_required_mounts.py                    | 135 ++++++++++++++++++
 .../ni/nix-required-mounts/package.nix        |  35 +++--
 .../ni/nix-required-mounts/pyproject.toml     |  18 +++
 4 files changed, 176 insertions(+), 147 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nix-required-mounts/main.py
 create mode 100644 pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py

diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
deleted file mode 100644
index 1d263dcd1028..000000000000
--- a/pkgs/by-name/ni/nix-required-mounts/main.py
+++ /dev/null
@@ -1,135 +0,0 @@
-#!/usr/bin/env python3
-
-import glob
-import json
-import subprocess
-import textwrap
-from argparse import ArgumentParser
-from itertools import chain
-from pathlib import Path
-from sys import stderr
-from typing import Dict, List, TypedDict
-
-
-class Pattern(TypedDict):
-    onFeatures: List[str]
-    paths: List[str]  # List of glob patterns
-
-
-class HookConfig(TypedDict):
-    nixExe: str
-    allowedPatterns: Dict[str, Pattern]
-
-
-parser = ArgumentParser("pre-build-hook")
-parser.add_argument("derivation_path")
-parser.add_argument("sandbox_path", nargs="?")
-parser.add_argument("--config", type=Path)
-parser.add_argument(
-    "--issue-command",
-    choices=("always", "conditional", "never"),
-    default="conditional",
-    help="Whether to print extra-sandbox-paths",
-)
-parser.add_argument(
-    "--issue-stop",
-    choices=("always", "conditional", "never"),
-    default="conditional",
-    help="Whether to print the final empty line",
-)
-
-
-def symlink_parents(p: Path) -> List[Path]:
-    out = []
-    while p.is_symlink() and p not in out:
-        p = p.readlink()
-        out.append(p)
-    return out
-
-
-def get_strings(drv_env: dict, name: str) -> List[str]:
-    if "__json" in drv_env:
-        return list(json.loads(drv_env["__json"]).get(name, []))
-    else:
-        return drv_env.get(name, "").split()
-
-
-def entrypoint():
-    args = parser.parse_args()
-    drv_path = args.derivation_path
-
-    with open(args.config, "r") as f:
-        config = json.load(f)
-
-    if not Path(drv_path).exists():
-        print(
-            f"[E] {drv_path} doesn't exist."
-            " Cf. https://github.com/NixOS/nix/issues/9272"
-            " Exiting the hook",
-            file=stderr,
-        )
-
-    proc = subprocess.run(
-        [
-            config["nixExe"],
-            "show-derivation",
-            drv_path,
-        ],
-        capture_output=True,
-    )
-    try:
-        parsed_drv = json.loads(proc.stdout)
-    except json.JSONDecodeError:
-        print(
-            "[E] Couldn't parse the output of"
-            "`nix show-derivation`"
-            f". Expected JSON, observed: {proc.stdout}",
-            file=stderr,
-        )
-        print(
-            textwrap.indent(proc.stdout.decode("utf8"), prefix=" " * 4),
-            file=stderr,
-        )
-        print("[I] Exiting the nix-required-binds hook", file=stderr)
-        return
-    [canon_drv_path] = parsed_drv.keys()
-
-    allowed_patterns = config["allowedPatterns"]
-    known_features = set(
-        chain.from_iterable(
-            pattern["onFeatures"] for pattern in allowed_patterns.values()
-        )
-    )
-
-    parsed_drv = parsed_drv[canon_drv_path]
-    drv_env = parsed_drv.get("env", {})
-    features = get_strings(drv_env, "requiredSystemFeatures")
-    features = list(filter(known_features.__contains__, features))
-
-    patterns = list(
-        chain.from_iterable(allowed_patterns[f]["paths"] for f in features)
-    )  # noqa: E501
-
-    roots = sorted(
-        set(Path(path) for pattern in patterns for path in glob.glob(pattern))
-    )
-
-    # the pre-build-hook command
-    if args.issue_command == "always" or (
-        args.issue_command == "conditional" and roots
-    ):
-        print("extra-sandbox-paths")
-
-    # arguments, one per line
-    for p in roots:
-        guest_path, host_path = p, p
-        print(f"{guest_path}={host_path}")
-
-    # terminated by an empty line
-    something_to_terminate = args.issue_stop == "conditional" and roots
-    if args.issue_stop == "always" or something_to_terminate:
-        print()
-
-
-if __name__ == "__main__":
-    entrypoint()
diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
new file mode 100644
index 000000000000..1d263dcd1028
--- /dev/null
+++ b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
@@ -0,0 +1,135 @@
+#!/usr/bin/env python3
+
+import glob
+import json
+import subprocess
+import textwrap
+from argparse import ArgumentParser
+from itertools import chain
+from pathlib import Path
+from sys import stderr
+from typing import Dict, List, TypedDict
+
+
+class Pattern(TypedDict):
+    onFeatures: List[str]
+    paths: List[str]  # List of glob patterns
+
+
+class HookConfig(TypedDict):
+    nixExe: str
+    allowedPatterns: Dict[str, Pattern]
+
+
+parser = ArgumentParser("pre-build-hook")
+parser.add_argument("derivation_path")
+parser.add_argument("sandbox_path", nargs="?")
+parser.add_argument("--config", type=Path)
+parser.add_argument(
+    "--issue-command",
+    choices=("always", "conditional", "never"),
+    default="conditional",
+    help="Whether to print extra-sandbox-paths",
+)
+parser.add_argument(
+    "--issue-stop",
+    choices=("always", "conditional", "never"),
+    default="conditional",
+    help="Whether to print the final empty line",
+)
+
+
+def symlink_parents(p: Path) -> List[Path]:
+    out = []
+    while p.is_symlink() and p not in out:
+        p = p.readlink()
+        out.append(p)
+    return out
+
+
+def get_strings(drv_env: dict, name: str) -> List[str]:
+    if "__json" in drv_env:
+        return list(json.loads(drv_env["__json"]).get(name, []))
+    else:
+        return drv_env.get(name, "").split()
+
+
+def entrypoint():
+    args = parser.parse_args()
+    drv_path = args.derivation_path
+
+    with open(args.config, "r") as f:
+        config = json.load(f)
+
+    if not Path(drv_path).exists():
+        print(
+            f"[E] {drv_path} doesn't exist."
+            " Cf. https://github.com/NixOS/nix/issues/9272"
+            " Exiting the hook",
+            file=stderr,
+        )
+
+    proc = subprocess.run(
+        [
+            config["nixExe"],
+            "show-derivation",
+            drv_path,
+        ],
+        capture_output=True,
+    )
+    try:
+        parsed_drv = json.loads(proc.stdout)
+    except json.JSONDecodeError:
+        print(
+            "[E] Couldn't parse the output of"
+            "`nix show-derivation`"
+            f". Expected JSON, observed: {proc.stdout}",
+            file=stderr,
+        )
+        print(
+            textwrap.indent(proc.stdout.decode("utf8"), prefix=" " * 4),
+            file=stderr,
+        )
+        print("[I] Exiting the nix-required-binds hook", file=stderr)
+        return
+    [canon_drv_path] = parsed_drv.keys()
+
+    allowed_patterns = config["allowedPatterns"]
+    known_features = set(
+        chain.from_iterable(
+            pattern["onFeatures"] for pattern in allowed_patterns.values()
+        )
+    )
+
+    parsed_drv = parsed_drv[canon_drv_path]
+    drv_env = parsed_drv.get("env", {})
+    features = get_strings(drv_env, "requiredSystemFeatures")
+    features = list(filter(known_features.__contains__, features))
+
+    patterns = list(
+        chain.from_iterable(allowed_patterns[f]["paths"] for f in features)
+    )  # noqa: E501
+
+    roots = sorted(
+        set(Path(path) for pattern in patterns for path in glob.glob(pattern))
+    )
+
+    # the pre-build-hook command
+    if args.issue_command == "always" or (
+        args.issue_command == "conditional" and roots
+    ):
+        print("extra-sandbox-paths")
+
+    # arguments, one per line
+    for p in roots:
+        guest_path, host_path = p, p
+        print(f"{guest_path}={host_path}")
+
+    # terminated by an empty line
+    something_to_terminate = args.issue_stop == "conditional" and roots
+    if args.issue_stop == "always" or something_to_terminate:
+        print()
+
+
+if __name__ == "__main__":
+    entrypoint()
diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
index dbb35356b7af..c1411a6d2a80 100644
--- a/pkgs/by-name/ni/nix-required-mounts/package.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/package.nix
@@ -28,27 +28,38 @@ let
     inherit allowedPatterns;
     nixExe = lib.getExe nix;
   };
-  pname = "nix-required-mounts";
+  attrs = builtins.fromTOML (builtins.readFile ./pyproject.toml);
+  pname = attrs.project.name;
+  inherit (attrs.project) version;
 in
 
-runCommand pname
+python3Packages.buildPythonApplication
 {
+  inherit pname version;
+  pyproject = true;
+
+  src = lib.cleanSource ./.;
+
   nativeBuildInputs = [
     makeWrapper
-    python3Packages.wrapPython
+    python3Packages.setuptools
   ];
+
+  postFixup = ''
+    wrapProgram $out/bin/${pname} --add-flags "--config ${confPath}"
+  '';
+
   passthru = {
     inherit allowedPatterns;
     tests = {
       inherit (nixosTests) nix-required-mounts;
     };
   };
-  meta.mainProgram = pname;
-} ''
-  ${lib.getExe buildPackages.python3.pkgs.flake8} ${./main.py}
-
-  mkdir -p $out/bin
-  install ${./main.py} $out/bin/${pname}
-  wrapProgram $out/bin/${pname} --add-flags "--config ${confPath}"
-  wrapPythonPrograms
-''
+  meta = {
+    inherit (attrs.project) description;
+    homepage = attrs.project.urls.Homepage;
+    license = lib.licenses.mit;
+    mainProgram = attrs.project.name;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+  };
+}
diff --git a/pkgs/by-name/ni/nix-required-mounts/pyproject.toml b/pkgs/by-name/ni/nix-required-mounts/pyproject.toml
index a8f43fefdf14..bb754e08ab1d 100644
--- a/pkgs/by-name/ni/nix-required-mounts/pyproject.toml
+++ b/pkgs/by-name/ni/nix-required-mounts/pyproject.toml
@@ -1,2 +1,20 @@
+[build-system]
+build-backend = "setuptools.build_meta"
+requires = [ "setuptools" ]
+
+[project]
+name = "nix-required-mounts"
+version = "0.0.1"
+description = """
+A --pre-build-hook for Nix, \
+that allows to expose extra paths in the build sandbox \
+based on derivations' requiredSystemFeatrues"""
+
+[project.urls]
+Homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ni/nix-required-mounts"
+
+[project.scripts]
+nix-required-mounts = "nix_required_mounts:entrypoint"
+
 [tool.black]
 line-length = 79
