From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.fileset.fileFilter`: init
Date: Tue, 10 Oct 2023 17:14:31 +0000
Message-ID: <260265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260265
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is another split off from [the WIP fileset combinators PR](https://github.com/NixOS/nixpkgs/pull/222981).

This adds one function:
- `lib.fileset.fileFilter :: (Attrs -> Bool) -> FileSet -> FileSet`
  Filter the files from a file set based on a predicate function:
  ```nix
  # Includes all regular default.nix files from the current directory
  fileFilter (file: file.name == "default.nix" && file.type == "regular") ./.
  ```

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Docs
- [x] Tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260265
base-commit: 5fb487096d9357584365216e0485c421f50dcba0
