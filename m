From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fftw3.dev: cmake files incomplete
Date: Wed, 28 Jun 2023 14:07:13 +0000
Message-ID: <240346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240346
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It seems as if `${fftw.dev}/lib/cmake/fftw3/FFTW3Config.cmake` tries to include `${CMAKE_CURRENT_LIST_DIR}/FFTW3LibraryDepends.cmake}` (cmake syntax).

This file is not pacakged, and according to `nix-locate` and a recently updated database not known in any hydra generated paths.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#fftw^dev`
2. inspect `result-dev/lib/cmake/fftw3/FFTW3Config.cmake` and see `include ("${CMAKE_CURRENT_LIST_DIR}/FFTW3LibraryDepends.cmake")` (at the time of writing this on line 13)
3. inspect `result-dev/lib/cmake/fftw3` and do not find the `FFTW3LibraryDepends.cmake`

Alternative repro:

1. Clone https://github.com/duckyondiscord/desktop-visualizer
2. create `shell.nix`:
   ```nix
   { pkgs ? import <nixpkgs> {} }:
   pkgs.mkShell {
     packages = with pkgs.buildPackages; [
       gcc cmake fftw sfml inih libpulseaudio pkg-config xorg.libX11
     ];
   }
   ```
3. `nix-shell`
4. `mkdir build; cd build; cmake ..`
5. See error: Cmake can't find file mentioned above

### Expected behavior

The file exists and Cmake can succesfully include it

Alternative expectation: The file exists somewhere else and the existing files are patched to find the file there

### Screenshots

### Additional context

This problem came up in a chat. The provided `shell.nix` is not mine, but by the user having the problem building their software.

### Notify maintainers

Blame based ping:

* @markuskowa
* @SuperSandro2000
* @Shawn8901
* @Tungsten842
* @johnae

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240346
