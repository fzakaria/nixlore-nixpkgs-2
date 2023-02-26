From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildDotnetModule`: `makeWrapperArgs` produces unexpected Bash array elements
Date: Sun, 26 Feb 2023 13:53:07 +0000
Message-ID: <218449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218449
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to do something similar to the following:

https://github.com/NixOS/nixpkgs/blob/94d78e46ede53556fe359a0a9731990b985fbe7a/pkgs/tools/admin/gam/default.nix#L40-L49

Apparently, however, `buildDotnetModule` does not translate the Nix list `makeWrapperArgs` into a Bash array as I'd expect. I see the following error:

```
Executing dotnetFixupPhase

Builder called die: makeWrapper doesn't understand the arg RUNNER_ROOT="${RUNNER_ROOT:-"$HOME/.github-runner"}"'
Backtrace:
181 makeShellWrapper /nix/store/z11jvj1i0i1nkrz0d4f6wy3xnk0nfsdj-make-shell-wrapper-hook/nix-support/setup-hook
36 makeWrapper /nix/store/z11jvj1i0i1nkrz0d4f6wy3xnk0nfsdj-make-shell-wrapper-hook/nix-support/setup-hook
11 wrapDotnetProgram /nix/store/fdii3fpq2ls9q7iqkri15j3k4nnsmdhx-dotnet-fixup-hook/nix-support/setup-hook
28 dotnetFixupHook /nix/store/fdii3fpq2ls9q7iqkri15j3k4nnsmdhx-dotnet-fixup-hook/nix-support/setup-hook
1582 genericBuild /nix/store/v3fn6w6kys2gyh13ism5cq1f9p3x0bv5-stdenv-linux/setup
6 main /nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh
```

### Steps To Reproduce

Add `makeWrapperArgs` to the `buildDotnetModule` attributes which contains a `--run` argument with whitespace. For example:

```nix
buildDotnetModule {
  # ...
  
  makeWrapperArgs = [
    ''--run 'export RUNNER_ROOT="''${RUNNER_ROOT:-"$HOME/.github-runner"}"' ''
    ''--run 'mkdir -p "$RUNNER_ROOT"' ''
    ''--chdir "$out"''
  ];
  
  # ...
}
```

This results in a bash array with the following items (one per line):

```
--run
'export
RUNNER_ROOT="${RUNNER_ROOT:-"$HOME/.github-runner"}"'
--run
'mkdir
-p
"$RUNNER_ROOT"'
--chdir
"$out"
--prefix
LD_LIBRARY_PATH
:
/nix/store/jlx2nfpi73sjb0f3096cly5ik8arw9k9-icu4c-72.1/lib
```

### Expected behavior

```
--run
export RUNNER_ROOT="${RUNNER_ROOT:-"$HOME/.github-runner"}"
--run
mkdir -p "$RUNNER_ROOT"
--chdir
/nix/store/f5wzr6cncrvvis3mnp01i1cykm5r7gi9-github-runner-2.302.1
--prefix
LD_LIBRARY_PATH
:
/nix/store/jlx2nfpi73sjb0f3096cly5ik8arw9k9-icu4c-72.1/lib
```

### Additional context

Use the following patch to print the array members:

```patch
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
index 59df9b319af..9dc9df7fbc9 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-fixup-hook.sh
@@ -1,5 +1,6 @@
 # Inherit arguments from the derivation
 makeWrapperArgs=( ${makeWrapperArgs-} )
+printf '%s\n' "${makeWrapperArgs[@]}"

 # First argument is the executable you want to wrap,
 # the second is the destination for the wrapper.
```

### Notify maintainers

@IvarWithoutBones
@mdarocha 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.15, NixOS, 23.05 (Stoat), 23.05.20230212.d917136`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/store/7m0y4s8bd0pj7mazwdxrwa2m14hplims-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218449
