From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Thu, 25 May 2023 20:47:00 +0000
Message-ID: <234070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
The `lib.filesystem.pathType` implementation now uses the new `builtins.readFileType` when available (in Nix 2.14) since https://github.com/NixOS/nixpkgs/pull/224834. But the tests introduced in that same PR weren't verified to work with 2.14, discovered in https://github.com/NixOS/nixpkgs/pull/233439, so this PR fixes that:
```
$ PATH=$(nix-build -A nixVersions.nix_2_14)/bin:"$PATH" lib/tests/filesystem.sh
test case failed:  lib.filesystem.pathType "/tmp/tmp.NXl2RIGW9m/non-existent" == error:
       … while calling the 'readFileType' builtin

         at «string»:1:46:

            1| { path }: let lib = import <nixpkgs/lib>; in lib.filesystem.pathType path
             |                                              ^

       error: getting status of '/tmp/tmp.NXl2RIGW9m/non-existent': No such file or directory, but error: evaluation aborted with the following error message: 'lib.filesystem.pathType: Path /tmp/tmp.NXl2RIGW9m/non-existent does not exist.' was expected
```
In addition, this PR fixes the tests for Nix version 2.3, since that's the minimum supported Nix version in Nixpkgs according to `lib/minver.nix`

And in order to ensure this doesn't happen again in the future, I created `nixVersions.minimum` to point to the Nix version from `lib/minver.nix`, and set up the `lib` tests to run with all of `nixVersions.minimum`, the default one, and `nixVersions.unstable`.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done
- [x] Ran the above command successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234070
base-commit: 7d9999f2c178882a4656283c12a7501243626bf7
