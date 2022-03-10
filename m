From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] overrideHaxeLibFromHMM: init, use for funkin
Date: Thu, 10 Mar 2022 17:34:28 +0000
Message-ID: <163583.patch.ace45b44b8a4@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/ace45b44b8a49d51085290c0b0cf71b536d9bbab
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haxe/override-haxe-lib-from-hmm.nix       | 108 ++++++++++
 pkgs/build-support/haxe/update-hmm-hashes.py  |  68 +++++++
 pkgs/by-name/fu/funkin/hashes.json            |  30 +++
 pkgs/by-name/fu/funkin/hmm.json               | 188 ++++++++++++++++++
 pkgs/by-name/fu/funkin/package.nix            | 172 +++-------------
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/haxe-packages.nix              |   4 +
 7 files changed, 432 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/build-support/haxe/override-haxe-lib-from-hmm.nix
 create mode 100644 pkgs/build-support/haxe/update-hmm-hashes.py
 create mode 100644 pkgs/by-name/fu/funkin/hashes.json
 create mode 100644 pkgs/by-name/fu/funkin/hmm.json

diff --git a/pkgs/build-support/haxe/override-haxe-lib-from-hmm.nix b/pkgs/build-support/haxe/override-haxe-lib-from-hmm.nix
new file mode 100644
index 000000000000..c8b49be2ab7c
--- /dev/null
+++ b/pkgs/build-support/haxe/override-haxe-lib-from-hmm.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  haxePackages,
+  fetchgit,
+  fetchzip,
+}:
+
+/**
+  This tool can be used to convert as set of derivation containing haxe dependencies (as from haxe-packages.nix) to use version specified in an hmm.json file, used by certain project as a lock file.
+  To update (or initiate it) for a package:
+    1. copy the hmm.json file in the package folder
+    2. run update-hmm-hashes.py (you will to have nix-prefetch-git in the PATH, which is packaged in nixpkgs under the same name).
+      It take as argument a path to the hmm.json file, and a path to an output json file that contains the hashes for the dependancies (usually named hashes.json)
+    3. In the Nix package file, call this function with at least an hmm file, an hashes file, and a list of haxe packages that are to be overwritten.
+
+  # Inputs
+
+  `hmm` (AttrSet)
+
+  : The content of JSON hmm.json file, already loaded (like with lib.importJSON)
+
+  `hashes` (AttrSet)
+
+  : The content of the hashes.json file, already loaded (like with lib.importJSON)
+
+  `packages` ([Derivation])
+
+  : List of haxe packages as built by `buildHaxeLib`
+*/
+{
+  hmm,
+  hashes,
+  packages,
+}:
+
+let
+  index_override = lib.listToAttrs (
+    map (override: {
+      name = override.name;
+      value = override;
+    }) hmm.dependencies
+  );
+
+  fetch_overriden_source =
+    override:
+    if override.type == "git" then
+      fetchgit {
+        url = override.url;
+        rev = override.ref;
+        hash = hashes."git-${override.ref}";
+      }
+    else if override.type == "haxelib" then
+      fetchzip {
+        url = "http://lib.haxe.org/files/3.0/${
+          lib.replaceStrings [ "." ] [ "," ] "${override.name}-${override.version}"
+        }.zip";
+        hash = hashes."haxelib-${override.name}-${override.version}";
+      }
+    else
+      throw "Unsupported hmm dependency type \"${override.type}\"";
+
+  override_haxe_dependencies =
+    derivations:
+    map (
+      d:
+      let
+        libname = ((d.passthru or { }).haxe_libname or null);
+      in
+      if libname != null then
+        if libname ? overriden_packages then overriden_packages."${libname}" else d
+      else
+        d
+    ) derivations;
+
+  override_package =
+    package:
+    let
+      libname = package.passthru.haxe_libname;
+
+      overrided_src_but_no_build_override =
+        if lib.hasAttr libname index_override then
+          let
+            new_source = fetch_overriden_source index_override."${libname}";
+          in
+          if new_source != null then
+            package.overrideAttrs (old: {
+              src = new_source;
+            })
+          else
+            package
+        else
+          package;
+
+      overrided_src_and_input = overrided_src_but_no_build_override.overrideAttrs (old: {
+        buildInputs = override_haxe_dependencies (old.buildInputs or [ ]);
+        propagatedBuildInputs = override_haxe_dependencies (old.propagatedBuildInputs or [ ]);
+      });
+    in
+    overrided_src_and_input;
+
+  overriden_packages = lib.listToAttrs (
+    map (package: {
+      name = package.passthru.haxe_libname;
+      value = override_package package;
+    }) packages
+  );
+in
+lib.mapAttrsToList (name: value: value) overriden_packages
diff --git a/pkgs/build-support/haxe/update-hmm-hashes.py b/pkgs/build-support/haxe/update-hmm-hashes.py
new file mode 100644
index 000000000000..9b1d6e69ecaf
--- /dev/null
+++ b/pkgs/build-support/haxe/update-hmm-hashes.py
@@ -0,0 +1,68 @@
+import subprocess
+import json
+import sys
+
+if len(sys.argv) != 3:
+    print(
+        "Use: update-hmm-hashes.py <path to input hmm.json> <path to output hashes.json>"
+    )
+    exit
+
+input_hmm_path = sys.argv[1]
+output_hashes_path = sys.argv[2]
+
+hmm_file = open(input_hmm_path)
+hmm_json = json.load(hmm_file)
+hmm_file.close()
+
+hashes = {}
+
+for dependency in hmm_json["dependencies"]:
+    print(dependency)
+    if dependency["type"] == "git":
+        output = subprocess.check_output(
+            [
+                "nix-prefetch-git",
+                "--url",
+                dependency["url"],
+                "--rev",
+                dependency["ref"],
+                "--quiet",
+            ]
+        )
+        hash = json.loads(output)["hash"]
+        hashes["git-" + dependency["ref"]] = hash
+    elif dependency["type"] == "haxelib":
+        url = "http://lib.haxe.org/files/3.0/{}.zip".format(
+            "{}-{}".format(dependency["name"], dependency["version"]).replace(".", ",")
+        )
+        try:
+            output_err = subprocess.check_output(
+                [
+                    "nix-build",
+                    "-E",
+                    '(import <nixpkgs> {}).fetchzip {url = "'
+                    + url
+                    + '"; sha256=""; stripRoot=false;}',
+                ],
+                stderr=subprocess.STDOUT,
+            )
+        except subprocess.CalledProcessError as e:
+            output_err = e.output
+
+        hash = None
+        for line in output_err.decode().split("\n"):
+            if "   got:" in line:
+                hash = line.split("got:")[1].strip()
+
+        if hash is None:
+            print("hash not found in output:")
+            print(output_err)
+            raise BaseException("Hash not found")
+
+        hashes["haxelib-" + dependency["name"] + "-" + dependency["version"]] = hash
+
+
+hashes_output = open(output_hashes_path, "w")
+json.dump(hashes, hashes_output, indent="  ")
+hashes_output.close()
diff --git a/pkgs/by-name/fu/funkin/hashes.json b/pkgs/by-name/fu/funkin/hashes.json
new file mode 100644
index 000000000000..1f2c14b6550e
--- /dev/null
+++ b/pkgs/by-name/fu/funkin/hashes.json
@@ -0,0 +1,30 @@
+{
+  "git-2d83fa863ef0c1eace5f1cf67c3ac315d1a3a8a5": "sha256-DHnOv8jWPeGDqedpdu05+6rFiSWrZpNZPY9e94SkjD8=",
+  "git-a7d8e3bad89a0a3506a4714121f73d8e34522c49": "sha256-8whUD7LftJuWPBo0UDgNnBZ5FFmo4TD0I6bO3NrXBJU=",
+  "git-a523c3b56622f0640933944171efed46929e360e": "sha256-KkR6an72UJkAMD3E9AMShA8Klf06K1EWyQXMH4t7s2Q=",
+  "haxelib-flixel-text-input-1.1.0": "sha256-vcBrFkaEoshVmPZfOEwGVmLXVjhsDJozSrlmVGPZ2bw=",
+  "git-719b4f10d94186ed55f6fef1b6618d32abec8c15": "sha256-avHZGjZ6sxaiDrKUafd3K7qcj7AZ1QP1UAkAQKDhnZA=",
+  "git-17e0d59fdbc2b6283a5c0e4df41f1c7f27b71c49": "sha256-4vRzBMjY5rXcVfqkgRxkYG6dtgVPaddvOlTuO0zLO8A=",
+  "git-f986332ba5ab02abd386ce662578baf04904604a": "sha256-QZCFybEVB5j6IoxeMmR0SR7ZTeQs7uN/NtVzE1ekiyM=",
+  "haxelib-format-3.5.0": "sha256-5vZ7b+P74uGx0Gb7X/+jbsx5048dO/jv5nqCDtw5y/A=",
+  "git-38261833590773cb1de34ac5d11e0825696fc340": "sha256-uvln//zhcY7iumJxnN/sNEduE7v43BHA3s/XYJhj6dE=",
+  "git-57f5d47f2533fd0c3dcd025a86cb86c0dfa0b6d2": "sha256-aa73zpeExfmoa2b2jSlyWiQGIc5H7Q1ZcwZnJF3tkR8=",
+  "haxelib-hamcrest-3.0.0": "sha256-EHmgCgTEB8OJyNqOxNczoMXKeFIotEs4OpAvx4Ro2gg=",
+  "git-0212d8fdfcafeb5f0d5a41e1ddba8ff21d0e183b": "sha256-u7Uvl04/jBlsehmXFSHY5YLdZ9zKdqLrhANdsxWTELA=",
+  "git-63a906a6148958dbfde8c7b48d90b0693767fd95": "sha256-2TnACutoX5pn3mEpIA5Gv8tAQGtZ1IB6NAWtTVC1q+A=",
+  "haxelib-hscript-2.5.0": "sha256-R+RuoVkw6DiR4bHZZIr1AfYcdDcgE2McxpJuubqvGeU=",
+  "git-61b98a7a353b7f529a8fec84ed9afc919a2dffdd": "sha256-NXh1CoNmWcCUbWme5IsGpfd/JL2A6bbSzhrgW+is2Tc=",
+  "haxelib-hxcpp-4.3.2": "sha256-mm0JObjNgi9JSLRv7IUAZeMUFV2f8+7OG8FhRWtNlqQ=",
+  "git-147294123f983e35f50a966741474438069a7a8f": "sha256-QVQsamTv1VSiiecDq5P031JRiuyLhlMyQQQUJ6S0gIA=",
+  "haxelib-hxp-1.2.2": "sha256-jCNgGdaLhW01Xjp4c91+boIfboQcPt3M5jBLkkvUWFg=",
+  "git-a8c26f18463c98da32f744c214fe02273e1823fa": "sha256-oCryNSdFAXnlhEschnk2XYd8MdPxndXx5O6sX5ncuik=",
+  "git-872ff6db2f2d27c0243d4ff76802121ded550dd7": "sha256-tFOwdJUJf+wSULDnXK1ePJh1DR+pj+rxHt2gznolRt8=",
+  "git-06c0499ed8f80628a0e6e55ffa32c3cbd688a838": "sha256-bIuUusfy2zlfmJ+kRN8RHcFTkkQ69fp6aZow8A3umVs=",
+  "git-c3c47cd682b0b202a41caee95321989391b617ef": "sha256-lihFPcZME9HndfsMVPRiXdgbcUCH0ONZqoJqbIRsV6g=",
+  "git-13d77a0a8eaf5e789ef5dae6cd33eee812deda36": "sha256-QkgUlGBoiJgnKDn2z1ghI3yykZhpC1df5Pz4hXKhNSI=",
+  "git-f61be7f7ba796595f45023ca65164a485aba0e7e": "sha256-A0IbmZF9LYkoa6LOtoG9O3jD0eSIHw69Gugh5OJOtYs=",
+  "git-228c1b5063911e2ad75cef6e3168ef0a4b9f9134": "sha256-fZHcNZ7yR4+BKCPda7s3fiS68DRakYVMiljrQZ0+69s=",
+  "git-bfbe30d81601b3543d80dce580108ad6b7e182c7": "sha256-vdHrs+lfEW7ZH9Mu4iOaEVVE+gruTnjWDIfScyaS7KA=",
+  "git-22605ff44f01971d599641790d6bae4869f7d9f4": "sha256-wUYGO3YdddM95LZtdQF/n8zyVo207tLvMO/63SI3nxk=",
+  "git-cf8d213589a2c7ce4a59b0fdba9e8ff36bc029fa": "sha256-eTldd/SG8xXRwiL1fcO6JYQD6EI9AgsmUlTpdwFLvQo="
+}
\ No newline at end of file
diff --git a/pkgs/by-name/fu/funkin/hmm.json b/pkgs/by-name/fu/funkin/hmm.json
new file mode 100644
index 000000000000..68e0c5cb030c
--- /dev/null
+++ b/pkgs/by-name/fu/funkin/hmm.json
@@ -0,0 +1,188 @@
+{
+  "dependencies": [
+    {
+      "name": "discord_rpc",
+      "type": "git",
+      "dir": null,
+      "ref": "2d83fa863ef0c1eace5f1cf67c3ac315d1a3a8a5",
+      "url": "https://github.com/Aidan63/linc_discord-rpc"
+    },
+    {
+      "name": "flixel",
+      "type": "git",
+      "dir": null,
+      "ref": "a7d8e3bad89a0a3506a4714121f73d8e34522c49",
+      "url": "https://github.com/FunkinCrew/flixel"
+    },
+    {
+      "name": "flixel-addons",
+      "type": "git",
+      "dir": null,
+      "ref": "a523c3b56622f0640933944171efed46929e360e",
+      "url": "https://github.com/FunkinCrew/flixel-addons"
+    },
+    {
+      "name": "flixel-text-input",
+      "type": "haxelib",
+      "version": "1.1.0"
+    },
+    {
+      "name": "flixel-ui",
+      "type": "git",
+      "dir": null,
+      "ref": "719b4f10d94186ed55f6fef1b6618d32abec8c15",
+      "url": "https://github.com/HaxeFlixel/flixel-ui"
+    },
+    {
+      "name": "flxanimate",
+      "type": "git",
+      "dir": null,
+      "ref": "17e0d59fdbc2b6283a5c0e4df41f1c7f27b71c49",
+      "url": "https://github.com/FunkinCrew/flxanimate"
+    },
+    {
+      "name": "FlxPartialSound",
+      "type": "git",
+      "dir": null,
+      "ref": "f986332ba5ab02abd386ce662578baf04904604a",
+      "url": "https://github.com/FunkinCrew/FlxPartialSound.git"
+    },
+    {
+      "name": "format",
+      "type": "haxelib",
+      "version": "3.5.0"
+    },
+    {
+      "name": "funkin.vis",
+      "type": "git",
+      "dir": null,
+      "ref": "38261833590773cb1de34ac5d11e0825696fc340",
+      "url": "https://github.com/FunkinCrew/funkVis"
+    },
+    {
+      "name": "grig.audio",
+      "type": "git",
+      "dir": "src",
+      "ref": "57f5d47f2533fd0c3dcd025a86cb86c0dfa0b6d2",
+      "url": "https://gitlab.com/haxe-grig/grig.audio.git"
+    },
+    {
+      "name": "hamcrest",
+      "type": "haxelib",
+      "version": "3.0.0"
+    },
+    {
+      "name": "haxeui-core",
+      "type": "git",
+      "dir": null,
+      "ref": "0212d8fdfcafeb5f0d5a41e1ddba8ff21d0e183b",
+      "url": "https://github.com/haxeui/haxeui-core"
+    },
+    {
+      "name": "haxeui-flixel",
+      "type": "git",
+      "dir": null,
+      "ref": "63a906a6148958dbfde8c7b48d90b0693767fd95",
+      "url": "https://github.com/haxeui/haxeui-flixel"
+    },
+    {
+      "name": "hscript",
+      "type": "haxelib",
+      "version": "2.5.0"
+    },
+    {
+      "name": "hxCodec",
+      "type": "git",
+      "dir": null,
+      "ref": "61b98a7a353b7f529a8fec84ed9afc919a2dffdd",
+      "url": "https://github.com/FunkinCrew/hxCodec"
+    },
+    {
+      "name": "hxcpp",
+      "type": "haxelib",
+      "version": "4.3.2"
+    },
+    {
+      "name": "hxcpp-debug-server",
+      "type": "git",
+      "dir": "hxcpp-debug-server",
+      "ref": "147294123f983e35f50a966741474438069a7a8f",
+      "url": "https://github.com/FunkinCrew/hxcpp-debugger"
+    },
+    {
+      "name": "hxp",
+      "type": "haxelib",
+      "version": "1.2.2"
+    },
+    {
+      "name": "json2object",
+      "type": "git",
+      "dir": null,
+      "ref": "a8c26f18463c98da32f744c214fe02273e1823fa",
+      "url": "https://github.com/FunkinCrew/json2object"
+    },
+    {
+      "name": "lime",
+      "type": "git",
+      "dir": null,
+      "ref": "872ff6db2f2d27c0243d4ff76802121ded550dd7",
+      "url": "https://github.com/FunkinCrew/lime"
+    },
+    {
+      "name": "mconsole",
+      "type": "git",
+      "dir": null,
+      "ref": "06c0499ed8f80628a0e6e55ffa32c3cbd688a838",
+      "url": "https://github.com/massive-oss/mconsole"
+    },
+    {
+      "name": "mcover",
+      "type": "git",
+      "dir": "src",
+      "ref": "c3c47cd682b0b202a41caee95321989391b617ef",
+      "url": "https://github.com/massive-oss/mcover"
+    },
+    {
+      "name": "mockatoo",
+      "type": "git",
+      "dir": "src",
+      "ref": "13d77a0a8eaf5e789ef5dae6cd33eee812deda36",
+      "url": "https://github.com/FunkinCrew/mockatoo"
+    },
+    {
+      "name": "munit",
+      "type": "git",
+      "dir": "src",
+      "ref": "f61be7f7ba796595f45023ca65164a485aba0e7e",
+      "url": "https://github.com/FunkinCrew/MassiveUnit"
+    },
+    {
+      "name": "openfl",
+      "type": "git",
+      "dir": null,
+      "ref": "228c1b5063911e2ad75cef6e3168ef0a4b9f9134",
+      "url": "https://github.com/FunkinCrew/openfl"
+    },
+    {
+      "name": "polymod",
+      "type": "git",
+      "dir": null,
+      "ref": "bfbe30d81601b3543d80dce580108ad6b7e182c7",
+      "url": "https://github.com/larsiusprime/polymod"
+    },
+    {
+      "name": "thx.core",
+      "type": "git",
+      "dir": null,
+      "ref": "22605ff44f01971d599641790d6bae4869f7d9f4",
+      "url": "https://github.com/FunkinCrew/thx.core"
+    },
+    {
+      "name": "thx.semver",
+      "type": "git",
+      "dir": null,
+      "ref": "cf8d213589a2c7ce4a59b0fdba9e8ff36bc029fa",
+      "url": "https://github.com/FunkinCrew/thx.semver"
+    }
+  ]
+}
diff --git a/pkgs/by-name/fu/funkin/package.nix b/pkgs/by-name/fu/funkin/package.nix
index 34856b015420..cfef080efede 100644
--- a/pkgs/by-name/fu/funkin/package.nix
+++ b/pkgs/by-name/fu/funkin/package.nix
@@ -18,121 +18,9 @@
   libXinerama,
   libXrandr,
   makeDesktopItem,
+  overrideHaxeLibFromHMM
 }:
 
-let
-  flxanimate = haxePackages.flxanimate.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "flxanimate";
-      rev = "17e0d59fdbc2b6283a5c0e4df41f1c7f27b71c49";
-      sha256 = "sha256-4vRzBMjY5rXcVfqkgRxkYG6dtgVPaddvOlTuO0zLO8A=";
-    };
-    sha256 = null;
-  });
-
-  json2object = haxePackages.json2object.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "json2object";
-      rev = "a8c26f18463c98da32f744c214fe02273e1823fa";
-      sha256 = "sha256-oCryNSdFAXnlhEschnk2XYd8MdPxndXx5O6sX5ncuik=";
-    };
-    sha256 = null;
-  });
-
-  flixel = haxePackages.flixel.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "flixel";
-      rev = "a7d8e3bad89a0a3506a4714121f73d8e34522c49";
-      sha256 = "sha256-8whUD7LftJuWPBo0UDgNnBZ5FFmo4TD0I6bO3NrXBJU=";
-    };
-    sha256 = null;
-  });
-
-  flixel-addons = haxePackages.flixel-addons.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "flixel-addons";
-      rev = "a523c3b56622f0640933944171efed46929e360e";
-      sha256 = "sha256-KkR6an72UJkAMD3E9AMShA8Klf06K1EWyQXMH4t7s2Q=";
-    };
-    sha256 = null;
-  });
-
-  flixel-ui = haxePackages.flixel-ui.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "HaxeFlixel";
-      repo = "flixel-ui";
-      rev = "719b4f10d94186ed55f6fef1b6618d32abec8c15";
-      sha256 = "sha256-avHZGjZ6sxaiDrKUafd3K7qcj7AZ1QP1UAkAQKDhnZA=";
-    };
-    sha256 = null;
-  });
-
-  openfl = haxePackages.openfl.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "openfl";
-      rev = "228c1b5063911e2ad75cef6e3168ef0a4b9f9134";
-      sha256 = "sha256-fZHcNZ7yR4+BKCPda7s3fiS68DRakYVMiljrQZ0+69s=";
-    };
-    sha256 = null;
-  });
-
-  lime = haxePackages.lime.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "lime";
-      rev = "872ff6db2f2d27c0243d4ff76802121ded550dd7";
-      sha256 = "sha256-tFOwdJUJf+wSULDnXK1ePJh1DR+pj+rxHt2gznolRt8=";
-    };
-    sha256 = null;
-  });
-
-  thx_core = haxePackages.thx_core.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "fponticelli";
-      repo = "thx.core";
-      rev = "76d87418fadd92eb8e1b61f004cff27d656e53dd";
-      sha256 = "sha256-7B45I/h2FommdaRGrolEyMcoea+k7WlqYyPzZ10Bg/c=";
-    };
-    sha256 = null;
-  });
-
-  thx_semver = haxePackages.thx_semver.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "thx.semver";
-      rev = "cf8d213589a2c7ce4a59b0fdba9e8ff36bc029fa";
-      sha256 = "sha256-eTldd/SG8xXRwiL1fcO6JYQD6EI9AgsmUlTpdwFLvQo=";
-    };
-    sha256 = null;
-  });
-
-  hxcodec = haxePackages.hxcodec.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "FunkinCrew";
-      repo = "hxCodec";
-      rev = "61b98a7a353b7f529a8fec84ed9afc919a2dffdd";
-      sha256 = "sha256-NXh1CoNmWcCUbWme5IsGpfd/JL2A6bbSzhrgW+is2Tc=";
-    };
-    sha256 = null;
-  });
-
-  jsonpatch = haxePackages.jsonpatch.overrideAttrs (old: {
-    propagatedBuildInputs =
-      builtins.filter (x: x.pname != "thx.core") (old.propagatedBuildInputs or [ ])
-      ++ [ thx_core ];
-  });
-
-  polymod = haxePackages.polymod.overrideAttrs (old: {
-    propagatedBuildInputs =
-      builtins.filter (x: x.pname != "jsonpatch") (old.propagatedBuildInputs or [ ])
-      ++ [ jsonpatch ];
-  });
-in
 stdenv.mkDerivation rec {
   pname = "funkin";
   version = "0.4.1";
@@ -179,33 +67,37 @@ stdenv.mkDerivation rec {
       imagemagick
       copyDesktopItems
     ]
-    ++ (with haxePackages; [
-      # Here, in the same order as in the Project.xml file
-      hxcpp
-
-      lime
-      openfl
-      flixel
-
-      flixel-addons
-      hscript
-      flixel-ui
-      haxeui-core
-      haxeui-flixel
-      flixel-text-input
-      polymod
-      flxanimate
-      hxcodec
-      funkin.vis
-      grig.audio
-
-      format
-      hxp
-      FlxPartialSound
-      thx_core
-      thx_semver
-      json2object
-    ]);
+    ++ (overrideHaxeLibFromHMM {
+      hmm = lib.importJSON ./hmm.json;
+      hashes = lib.importJSON ./hashes.json;
+      packages = (with haxePackages; [
+        # Here, in the same order as in the Project.xml file
+        hxcpp
+
+        lime
+        openfl
+        flixel
+
+        flixel-addons
+        hscript
+        flixel-ui
+        haxeui-core
+        haxeui-flixel
+        flixel-text-input
+        polymod
+        flxanimate
+        hxcodec
+        funkin.vis
+        grig.audio
+
+        format
+        hxp
+        FlxPartialSound
+        thx_core
+        thx_semver
+        json2object
+      ]);
+    });
 
   buildInputs = [
     alsa-lib
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4985725b0377..4140af6e9e22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15494,6 +15494,8 @@ with pkgs;
   haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
   inherit (haxePackages) hxcpp;
 
+  overrideHaxeLibFromHMM = callPackage ../build-support/haxe/override-haxe-lib-from-hmm.nix { };
+
   hop = callPackage ../development/compilers/hop { };
 
   hop-cli = callPackage ../tools/admin/hop-cli {
diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 396372d7797d..b895c4876b70 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -39,6 +39,10 @@ let
         stripRoot = false;
       });
 
+      passthru = {
+        haxe_libname = libname;
+      };
+
       prePatch = attrs.prePatch or ''
         if [ $(ls . | wc -l) == 1 ]; then
           cd ./* || cd .
