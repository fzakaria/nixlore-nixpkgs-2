From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Wed, 05 Apr 2023 15:33:05 +0000
Message-ID: <224834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is related to the [path library effort](https://github.com/NixOS/nixpkgs/issues/210426).

Improves the `lib.sources.pathType`, `lib.sources.pathIsDirectory` and `lib.sources.pathIsRegularFile` functions, each of which is a single commit:
- Moves them to `lib.filesystem`, since they only work with the filesystem, they don't import any sources. The functions are still available in `lib.sources`, but will be deprecated after the next release.
- Add test cases
- Minor refactor
- Fix them for when the filesystem root `/` is passed. Previously they threw an unintuitive error:
  ```
  error: attribute '' missing
    
       at nixpkgs/lib/filesystem.nix:24:20:
    
           23|   */
           24|   pathType = path: (readDir (dirOf path)).${baseNameOf path};
             |                    ^
           25|
  ```
- Improve the `pathType` error message for invalid paths. Previously this was the error:
  ```
  error: attribute 'nonexistent' missing
    
       at nixpkgs/lib/filesystem.nix:29:10:
    
           28|     if dirOf path == path then "directory"
           29|     else (readDir (dirOf path)).${baseNameOf path};
             |          ^
           30|
  ```
- Improve documentation, adding a better description, a type and examples.
- Indicate that `pathType` can get replaced with the new [`builtins.readFileType`](https://nixos.org/manual/nix/unstable/language/builtins.html#builtins-readFileType) once Nix 2.14 is released

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

- Wrote docs, built and checked the manual (`nix-build doc`)
- Wrote and ran the tests
  - The new script `lib/tests/filesystem.sh` on its own
  - And the integration into `nix-build lib/tests/release.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224834
base-commit: ebb411ede3f515402cea4250b376407eb207582e
