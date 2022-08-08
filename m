From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] bats: Add library support
Date: Mon, 08 Aug 2022 18:45:10 +0000
Message-ID: <185694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185694
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Split off from https://github.com/NixOS/nixpkgs/pull/185022

The first commit creates packages for the main [bats](https://github.com/bats-core/bats-core) [libraries](https://bats-core.readthedocs.io/en/stable/writing-tests.html?highlight=library#libraries-and-add-ons).

The second commit adds a `bats.withLibraries (p: [ ... ])` function, which creates a `bats` wrapper where the `BATS_LIB_PATH` environment variable contains fallbacks for the given list of libraries.

This allows to e.g. use the [`bats-assert`](https://github.com/bats-core/bats-assert) library (which itself requires the [`bats-support`](https://github.com/bats-core/bats-support) library) with

    bats.withLibraries (p: [ p.bats-support p.bats-assert ])

In a `.bats` file you can then call [`bats_load_library`](https://bats-core.readthedocs.io/en/stable/writing-tests.html?highlight=library#bats-load-library-load-system-wide-libraries) to load the libraries in the `setup()` function:

    setup() {
      bats_load_library bats-support
      bats_load_library bats-assert
    }

Combining this with a `nix-shell` [shebang](https://nixos.org/manual/nix/unstable/command-ref/nix-shell.html#use-as-a--interpreter), a self-sufficient `my-tests.bats` file can look like this:

```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bats -p "bats.withLibraries (p: [ p.bats-support p.bats-assert ])"
# vim: filetype=sh

setup() {
  bats_load_library bats-support
  bats_load_library bats-assert

  bats_require_minimum_version 1.5.0

  # If you need the path to this file
  # DIR="$( cd "$( dirname "$BATS_TEST_FILENAME" )" >/dev/null 2>&1 && pwd )"
}

@test echo_hi {
  run -0 echo hi
  assert_output "hi"
}

@test cp_failure {
  run ! cp
  assert_line --index 0 "cp: missing file operand"
  assert_line --index 1 "Try 'cp --help' for more information."
}
```

and can be run with

```
$ ./x.bats
x.bats
 ✓ echo_hi
 ✓ cp_failure

2 tests, 0 failures
```

###### Things done

- [x] Tested by executing the above file

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185694
base-commit: aa07b78b9606daf1145a37f6299c6066939df075
