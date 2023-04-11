From: "mjjs" <mjjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Imgui: Code using Imgui fails to compile when using platform backend imports
Date: Tue, 11 Apr 2023 19:02:17 +0000
Message-ID: <225791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225791
X-GitHub-Login: mjjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to compile a program that uses the [sdl2 backend](https://github.com/ocornut/imgui/blob/master/backends/imgui_impl_sdl2.h) (or presumably any other) from the Imgui library, the compilation fails because the backend file imports `"imgui.h"`, which is not in the system include paths.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone the Imgui repository: https://github.com/ocornut/imgui.git
2. Enter the `examples/example_sdl2_opengl3` folder inside the repository.
3. Change the imgui imports in `main.cpp` to use the system wide headers:
- `"imgui.h"` -> `<imgui/imgui.h>`
- `"imgui_impl_sdl2.h"` -> `<imgui/backends/imgui_impl_sdl2.h>`
- `"imgui_impl_opengl3.h"` -> `<imgui/backends/imgui_impl_opengl3.h>`
4. Remove the `-I$(IMGUI_DIR)` and `-I$(IMGUI_DIR)/backends` include flags from the `CXXFLAGS` in `Makefile`.
5. Enter a nix-shell: `nix-shell -p imgui SDL2 gnumake`.
6. Run `make`.

The header file `imgui_impl_opengl3.h` fails to import `"imgui.h"`:
```
In file included from main.cpp:8:
/nix/store/1s5f16kyv5bnv34xlla943ncr03drq4j-imgui-1.89.4/include/imgui/backends/imgui_impl_opengl3.h:21:10: fatal error: imgui.h: No such file or directory
   21 | #include "imgui.h"      // IMGUI_IMPL_API
      |          ^~~~~~~~~
```
### Expected behavior
The code should compile.

### Screenshots
N/A

### Additional context
I was able to fix it locally by using a patch that changes the back-end header and source files to use the `<imgui/...>` imports, but I'm not sure if this is the proper way to do it.

Also, I'm not sure how I would add the backend sources to my compiler, as the corresponding source file [needs to be compiled](https://github.com/ocornut/imgui/blob/master/docs/BACKENDS.md) as well.

### Notify maintainers
@ryantm you seem to have commited into the file previously.
@wolfangaukang you seem to be listed as the maintainer.

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre470275.53dad94e874`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(mjs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225791
