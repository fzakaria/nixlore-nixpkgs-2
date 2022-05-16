From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Mon, 16 May 2022 15:23:03 +0000
Message-ID: <89214.c1127810944@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-1127810944
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that reminds me:
> It'd be nice to have some sort of wrapper, but how to wrap a python module? (As a workaround one can wrap the python interpreter.)

I recently wrote a python implementation of the clang wrapper and injected it to the python libclang package `__init__.py`. It feels a bit hack'y, because importing clang.cindex sets env vars $CPATH and $CPLUS_INCLUDE_PATH, but at least it only affects the python process importing that specific module (instead of all python processes having that module *available*).

You can find the implementation below. (Sorry, I don't have time to make a PR yet, but just wanted to get this out there.)

libclang-inject-header-paths.py.in:
```python
# This code is (to be) appended to the python libclang module __init__.py file.
#
# Pushing wrapping into the module itself, instead of the python interpreter,
# minimizes leaking environment variables like $CPATH (which, when containing
# *clang* headers, breaks gcc).
#
# Still, after the libclang/cindex module has been imported, the python process
# can no longer be used to invoke gcc as the $CPATH etc. envvars set here break
# it. But that's luckily a rare use case.
#
# Inspired by <nixpkgs>/pkgs/development/tools/clang-tools/wrapper.


def _buildcpath(args):
    """Extract and return include paths from the given compiler include
    options.

    Signature: List[str] -> List[str]
    """
    path = []
    after = []
    while len(args) > 0:
        if args[0] == "-isystem":
            args.pop(0)
            path.append(args[0])
        elif args[0] == "-idirafter":
            args.pop(0)
            after.append(args[0])
        args.pop(0)
    return path + after


def _get_flags(file):
    """Read file, return list of words.

    Signature: Path -> List[str]
    """
    return open(file).read().split()


def _set_compiler_env_vars():
    """Set $CPATH and $CPLUS_INCLUDE_PATH env vars from $NIX_CFLAGS_COMPILE"""
    import os

    nix_cflags_compile = os.environ.get("NIX_CFLAGS_COMPILE", "").split()
    orig_cpath = os.environ.get("CPATH", "").split()
    orig_cplus_include_path = os.environ.get("CPLUS_INCLUDE_PATH", "").split()

    new_cpath = (
        orig_cpath
        + _buildcpath(nix_cflags_compile + _get_flags("@clang@/nix-support/libc-cflags"))
        + ["@clang@/resource-root/include"]
    )

    new_cplus_include_path = (
        orig_cplus_include_path
        + _buildcpath(
            nix_cflags_compile
            + _get_flags("@clang@/nix-support/libcxx-cxxflags")
            + _get_flags("@clang@/nix-support/libc-cflags")
        )
        + ["@clang@/resource-root/include"]
    )

    os.environ["CPATH"] = ":".join(new_cpath)
    os.environ["CPLUS_INCLUDE_PATH"] = ":".join(new_cplus_include_path)


_set_compiler_env_vars()
```
And `mach-nix-overrides.nix` file to apply it:
```nix
# mach-nix overrides.
{pkgs}: [
  (pyfinal: pyprev: {
    # Patch/wrap libclang to find system headers. Do it in postInstall to work
    # even when mach-nix package provider is "wheel".
    #
    # The clang version must be selected by the caller, for example:
    #
    #   mach-nix.mkPython {
    #     ...
    #     overridesPost = import ./this_file.nix { pkgs = pkgs // { clang = pkgs.clang_12; }; };
    #   }
    libclang = pyprev.libclang.overridePythonAttrs (old: {
      postInstall =
        (old.postInstall or "")
        + ''
          init_file=$(find "$out" -name __init__.py)
          if ! [ -f "$init_file" ]; then
              echo "error: failed to find libclang __init__.py file to patch" >&2
              exit 1
          fi

          # Set variable(s) and run substituteAll.
          export clang="${pkgs.clang}"
          substituteAll "${./libclang-inject-header-paths.py.in}" ./inject_paths.py

          # Inject our wrapper code.
          cat ./inject_paths.py >> "$init_file"
        '';
    });
  })
]
```
