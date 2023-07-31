From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang can't build Windows executables: "unsupported option '-fPIC' for target 'i386-pc-windows-msvc18.0.0'"
Date: Mon, 31 Jul 2023 20:48:46 +0000
Message-ID: <246436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246436
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`clang` seems to go through the `cc-wrapper`, which doesn't allow building for other targets, when the same command succeeds on non-Nix distributions.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Create `main.c`:

       #include <Windows.h>

       int APIENTRY WinMain(HINSTANCE hInst, HINSTANCE hInstPrev, PSTR cmdline, int cmdshow)
       {
           return MessageBox(NULL, "hello, world", "caption", 0);
       }

2. Create `CMakeLists.txt`:

       project(example)
       SET(CMAKE_C_COMPILER   clang)

       include_directories(SYSTEM Win_include)
       include_directories(SYSTEM VC_include)
       include_directories(SYSTEM CaseSensitiveIncludes)

       add_compile_options(-target i386-pc-windows-msvc18.0.0)
       add_executable(main main.c)

3. Add MSVC includes (`Win_include`, `VC_include`, `CaseSensitiveIncludes`) from Visual Studio.

4. Run `mkdir build && cd build`

5. Run e.g. `NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/948d08a1f1b22ce4b1e4ebbd778e8f0616c7d00d.tar.gz nix-shell --command 'cmake .. && make' -p clang -p cmake`

### Expected behavior
Same result as when just running `cmake .. && make` on e.g. Arch Linux: the program is compiled successfully (and fails at linking).

### Actual behavior
Build fails with:

    clang-11: error: unsupported option '-fPIC' for target 'i386-pc-windows-msvc18.0.0'

It looks like `-fPIC` is added by `cc-wrapper` somewhere.

### Screenshots
N/A

### Additional context
Trying to Nix-ify an existing build infra which builds (32-bit) Windows executables from Linux.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/vladimir/channels/nixpkgs' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/vladimir/channels' does not exist, ignoring
error:
       … <borked>

         at «none»:0: (source not available)

       … while calling the 'import' builtin

         at «string»:1:18:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)

```
(probably due to https://bugs.archlinux.org/task/78828)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246436
