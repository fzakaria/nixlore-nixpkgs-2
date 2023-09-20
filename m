From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Wed, 20 Sep 2023 23:58:45 +0000
Message-ID: <256417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Another split-off from [the main file set combinators PR](https://github.com/NixOS/nixpkgs/pull/222981). This one adds two functions for debugging file sets:
- `lib.fileset.trace`: Trace a file set and return a value
  ```nix
  trace (unions [ ./Makefile ./src ./tests/run.sh ]) null
  ```
- `lib.fileset.traceVal`: Same, but it returns the file set itself
  ```nix
  toSource {
    root = ./.;
    fileset = traceVal (unions [
      ./Makefile
      ./src
      ./tests/run.sh
    ]);
  }
  ```

These both print the file set like this:
```
trace: /home/user/src/myProject
trace: - Makefile (regular)
trace: - src (all files in directory)
trace: - tests
trace:   - run.sh (regular)
```

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Implementation
  - [x] Tested
  - [x] Commented
- [x] Added user documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256417
base-commit: 91782588964678a13e7aa4b90910964d9db56314
