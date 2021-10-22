From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GLFW_CURSOR_DISABLED does not hide cursor on X11
Date: Fri, 22 Oct 2021 16:04:57 +0000
Message-ID: <142583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142583
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`glfwSetInputMode(window, GLFW_CURSOR, GLFW_CURSOR_DISABLED)` should hide the cursor but does not on X11.  I have not tested this on Wayland or Cocoa.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Fetch GLFW 3.3.x (to match unstable, which is currently 3.3.4)
2. With GLFW's dependencies (`cmake xorg.libX11 xorg.libXrandr libGL xorg.libXinerama xorg.libXcursor xorg.libXi xorg.libXext` on X11), build the library's examples.  The default CMake build should do the job:

   ```bash
   mkdir build
   cd build
   cmake ..
   cmake --build . -j `nproc`
   cd - # reset cwd
   ```
3. Execute `build/examples/wave` using `steam-run` or equivalent.  Verify that left clicking the window hides the cursor since `GLFW_CURSOR_DISABLED` is set.
4. With NixOS's `glfw`, build the example manually with `gcc -Ideps examples/wave.c -lglfw -lGL`.  Execute it and now clicking moves the cursor to the center of the window but does not hide it.

### Expected behavior
NixOS build should behave the same as the hand-built one.

### Additional context
GLFW_CURSOR_HIDDEN is also affected.

### Notify maintainers
@MarcWeber and @Twey

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.69, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre322215.9bf75dd50b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142583
