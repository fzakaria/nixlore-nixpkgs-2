From: "Theaninova" <Theaninova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 23 Jun 2025 12:48:34 +0000
Message-ID: <227230.c2996369093@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-2996369093
X-GitHub-Login: Theaninova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have platformio 6.1.15 and get this same error. [@mweinelt](https://github.com/mweinelt) , is your fix in 6.1.11 overwritten with the following releases? https://github.com/platformio/platformio-core/releases

Seems like there are more packages missing, and I think espidf is also using `pip` to check if all packages are present, so even if it can't install them you still need it for the whole thing to work.

Took me quite while to figure this one out but I finally managed to work around this issue with this overlay.

`flake.nix`
```nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [
            (final: prev: {
              platformio-core = prev.platformio-core.overrideAttrs (
                finalAttrs: prevAttrs: {
                  propagatedBuildInputs =
                    prevAttrs.propagatedBuildInputs
                    ++ (with prev.python3Packages; [
                      pip
                      rich-click
                      pyyaml
                      typing-extensions
                      wheel
                    ]);
                  patches = [
                    (prev.replaceVars
                      (prev.fetchpatch {
                        url = "https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/development/embedded/platformio/interpreter.patch";
                        hash = "sha256-qTJCNr95S/DVSLigsFDZyy8/Ch/ziiHjGG0lHjOsRSY=";
                      })
                      {
                        interpreter =
                          (prev.python3Packages.python.withPackages (_: finalAttrs.propagatedBuildInputs)).interpreter;
                      }
                    )
                  ] ++ (prev.lib.lists.drop 1 prevAttrs.patches);
                }
              );
              platformio = prev.platformio.override { platformio-core = final.platformio-core; };
            })
          ];
        };
      in
      {
        devShell = pkgs.mkShell {
          buildInputs = [ platformio ];
        };
      }
    );
}
```
If you use pioarduino <https://github.com/pioarduino> you need an additional patch for the platform package
`platformio.ini`
```ini
[env]
extra_scripts =
  pre:patch.py
```
`patch.py`
```py
from os.path import join, isfile, dirname
from os import listdir
import re

Import("env")

platform = env.GetProjectOption("platform")

pattern: re.Pattern = re.compile(
    r"^--- a\/.platformio\/([^/]+)\/([^/]+)\/(.+)$", re.MULTILINE
)

patch_folder = env.subst("$PROJECT_DIR/patches")
patch_files = filter(
    lambda f: isfile(f) and f.endswith(".patch"),
    map(lambda f: join(patch_folder, f), listdir(patch_folder)),
)

for patch in patch_files:
    with open(patch) as f:
        match = pattern.search(f.read())
    assert match is not None, f"Invalid patch file: {patch}"
    package_type = match.group(1)
    package_name = match.group(2)
    assert package_name, f"Invalid package name in patch file: {patch}"
    file_path = match.group(3)
    assert file_path, f"Invalid file path in patch file: {patch}"

    try:
        match package_type:
            case "packages":
                package_dir = env.PioPlatform().get_package_dir(package_name)
            case "platforms":
                if package_name != env.PioPlatform().name:
                    raise KeyError("Not the current platform")
                package_dir = dirname(env.PioPlatform().manifest_path)
            case _:
                assert False, f"Unsupported package type: {package_type}"

    except KeyError:
        continue

    patched_file = join(package_dir, file_path)
    assert isfile(patched_file), f"File not found: {patched_file}"
    original_file = f"{patched_file}.orig"

    if not isfile(original_file):
        env.Execute(Copy(original_file, patched_file))

    assert isfile(original_file)

    env.Execute("patch --output=%s %s %s" % (patched_file, original_file, patch))
```
`patches/espidf.py.patch`
```patch
diff --git a/.platformio/platforms/espressif32/builder/frameworks/espidf.py b/.platformio/platforms/espressif32/builder/frameworks/espidf.py.orig
index b77b733..90683d6 100644
--- a/.platformio/platforms/espressif32/builder/frameworks/espidf.py
+++ b/.platformio/platforms/espressif32/builder/frameworks/espidf.py.orig
@@ -47,12 +47,6 @@ from platformio.builder.tools.piolib import ProjectAsLibBuilder
 from platformio.project.config import ProjectConfig
 from platformio.package.version import get_original_version, pepver_to_semver
 
-# Added to avoid conflicts between installed Python packages from
-# the IDF virtual environment and PlatformIO Core
-# Note: This workaround can be safely deleted when PlatformIO 6.1.7 is released
-if os.environ.get("PYTHONPATH"):
-    del os.environ["PYTHONPATH"]
-
 env = DefaultEnvironment()
 env.SConscript("_embed_files.py", exports="env")
 
```
