From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `tests.nixpkgs-check-by-name` gives too big error messages
Date: Thu, 28 Sep 2023 01:35:06 +0000
Message-ID: <257748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257748
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

E.g. see https://github.com/NixOS/nixpkgs/actions/runs/6284675914/job/17066279733:
```

       error: attribute 'mainProgram' already defined at /home/runner/work/nixpkgs/nixpkgs/pkgs/by-name/he/hello/package.nix:43:5

       at /home/runner/work/nixpkgs/nixpkgs/pkgs/by-name/he/hello/package.nix:45:5:

           44|     platforms = platforms.all;
           45|     mainProgram = "hello";
             |     ^
           46|   };
I/O error:  Failed to run command "nix-instantiate" "--eval" "--json" "--strict" "--readonly-mode" "--restrict-eval" "--show-trace" "--expr" "# Takes a path to nixpkgs and a path to the json-encoded list of attributes to check.\n# Returns an attribute set containing information on each requested attribute.\n# If the attribute is missing from Nixpkgs it\'s also missing from the result.\n#\n# The returned information is an attribute set with:\n# - call_package_path: The <path> from `<attr> = callPackage <path> { ... }`,\n#   or null if it\'s not defined as with callPackage, or if the <path> is not a path\n# - is_derivation: The result of `lib.isDerivation <attr>`\n{\n  attrsPath,\n  nixpkgsPath,\n}:\nlet\n  attrs = builtins.fromJSON (builtins.readFile attrsPath);\n\n  # This overlay mocks callPackage to persist the path of the first argument\n  callPackageOverlay = self: super: {\n    callPackage = fn: args:\n      let\n        result = super.callPackage fn args;\n      in\n      if builtins.isAttrs result then\n        # If this was the last overlay to be applied, we could just only return the `_callPackagePath`,\n        # but that\'s not the case because stdenv has another overlays on top of user-provided ones.\n        # So to not break the stdenv build we need to return the mostly proper result here\n        result // {\n          _callPackagePath = fn;\n        }\n      else\n        # It\'s very rare that callPackage doesn\'t return an attribute set, but it can occur.\n        {\n          _callPackagePath = fn;\n        };\n  };\n\n  pkgs = import nixpkgsPath {\n    # Don\'t let the users home directory influence this result\n    config = { };\n    overlays = [ callPackageOverlay ];\n  };\n\n  attrInfo = attr: {\n    # These names are used by the deserializer on the Rust side\n    call_package_path =\n      if pkgs.${attr} ? _callPackagePath && builtins.isPath pkgs.${attr}._callPackagePath then\n        toString pkgs.${attr}._callPackagePath\n      else\n        null;\n    is_derivation = pkgs.lib.isDerivation pkgs.${attr};\n  };\n\n  attrInfos = builtins.listToAttrs (map (name: {\n    inherit name;\n    value = attrInfo name;\n  }) attrs);\n\nin\n# Filter out attributes not in Nixpkgs\nbuiltins.intersectAttrs pkgs attrInfos\n" "--arg" "attrsPath" "/tmp/.tmpLfhrCN" "-I" "/tmp/.tmpLfhrCN" "--arg" "nixpkgsPath" "/home/runner/work/nixpkgs/nixpkgs" "-I" "/home/runner/work/nixpkgs/nixpkgs"
Error: Process completed with exit code 2.
```
(well, GitHub comments doesn't wrap lines so it's not too bad, but there's a really long line here, which is hard to read in GitHub action logs)

The reason this happens is because `nix-instantiate` is called with an expression string as an argument: https://github.com/NixOS/nixpkgs/blob/efb617b055f5b93356c0d827313f6ae8a6723b14/pkgs/test/nixpkgs-check-by-name/src/eval.rs#L60-L61

This should be easy to fix by passing the expression on stdin instead, like `echo '1 + 1' | nix-instantiate --eval -`.

## To reproduce

In an up-to-date Nixpkgs checkout:
```
❯ nix-build -A tests.nixpkgs-check-by-name
/nix/store/5459hwgz18xzhmfb22kzvrq9jixmlhnz-nixpkgs-check-by-name
❯ result/bin/nixpkgs-check-by-name .
Validated successfully
❯ rm default.nix
❯ result/bin/nixpkgs-check-by-name .
error:
       … while calling anonymous lambda

         at «string»:9:1:

            8| # - is_derivation: The result of `lib.isDerivation <attr>`
            9| {
             | ^
           10|   attrsPath,

       error: getting status of '/home/tweagysil/src/nixpkgs/main/default.nix': No such file or directory
I/O error:  Failed to run command "nix-instantiate" "--eval" "--json" "--strict" "--readonly-mode" "--restrict-eval" "--show-trace" "--expr" "# Takes a path to nixpkgs and a path to the json-encoded list of attributes to check.\n# Returns an attribute set containing information on each requested attribute.\n# If the attribute is missing from Nixpkgs it\'s also missing from the result.\n#\n# The returned information is an attribute set with:\n# - call_package_path: The <path> from `<attr> = callPackage <path> { ... }`,\n#   or null if it\'s not defined as with callPackage, or if the <path> is not a path\n# - is_derivation: The result of `lib.isDerivation <attr>`\n{\n  attrsPath,\n  nixpkgsPath,\n}:\nlet\n  attrs = builtins.fromJSON (builtins.readFile attrsPath);\n\n  # This overlay mocks callPackage to persist the path of the first argument\n  callPackageOverlay = self: super: {\n    callPackage = fn: args:\n      let\n        result = super.callPackage fn args;\n      in\n      if builtins.isAttrs result then\n        # If this was the last overlay to be applied, we could just only return the `_callPackagePath`,\n        # but that\'s not the case because stdenv has another overlays on top of user-provided ones.\n        # So to not break the stdenv build we need to return the mostly proper result here\n        result // {\n          _callPackagePath = fn;\n        }\n      else\n        # It\'s very rare that callPackage doesn\'t return an attribute set, but it can occur.\n        {\n          _callPackagePath = fn;\n        };\n  };\n\n  pkgs = import nixpkgsPath {\n    # Don\'t let the users home directory influence this result\n    config = { };\n    overlays = [ callPackageOverlay ];\n  };\n\n  attrInfo = attr: {\n    # These names are used by the deserializer on the Rust side\n    call_package_path =\n      if pkgs.${attr} ? _callPackagePath && builtins.isPath pkgs.${attr}._callPackagePath then\n        toString pkgs.${attr}._callPackagePath\n      else\n        null;\n    is_derivation = pkgs.lib.isDerivation pkgs.${attr};\n  };\n\n  attrInfos = builtins.listToAttrs (map (name: {\n    inherit name;\n    value = attrInfo name;\n  }) attrs);\n\nin\n# Filter out attributes not in Nixpkgs\nbuiltins.intersectAttrs pkgs attrInfos\n" "--arg" "attrsPath" "/tmp/.tmpeYhQIY" "-I" "/tmp/.tmpeYhQIY" "--arg" "nixpkgsPath" "/home/tweagysil/src/nixpkgs/main" "-I" "/home/tweagysil/src/nixpkgs/main"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257748
