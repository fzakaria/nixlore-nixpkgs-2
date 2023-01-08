From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Racket FFI can't find external libraries
Date: Sun, 08 Jan 2023 10:07:43 +0000
Message-ID: <209660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209660
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running a racket program that depends on e.g. portaudio (in a shell that contains portaudio), racket reports an FFI error.

### Steps To Reproduce
```console
$ nix-shell -p racket portaudio pkgconfig
$ raco pkg install portaudio  # say yes to all the dependencies
$ echo "#lang racket
(require rsound)" > foo.rkt
$ racket foo.rkt
```
### Expected behavior

The program runs without error. Instead, I get this error:
```console
$ racket foo.rkt
rsound: Note: on Linux/unix, you need to install the libportaudio library yourself. Underlying error message: ffi-lib: could not load foreign library
  path: libportaudio.so.2
  system error: libportaudio.so.2: cannot open shared object file: No such file or directory
  context...:
   /nix/store/vk9ai7qwvn59m2nmx76z22g8hv4jyzwb-racket-8.5/share/racket/collects/racket/private/more-scheme.rkt:163:2: select-handler/no-breaks
   body of "/home/munksgaard/.local/share/racket/8.5/pkgs/portaudio/portaudio/portaudio.rkt"
```
If I supply the correct `LD_LIBRARY_PATH`, everything works as expected, so I'm guessing racket needs to be aware of where Nix puts shared libraries:

### Notify maintainers

@henrytill @vrthra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 22.11 (Raccoon), 22.11.20221107.667e558`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nix2105-21.05, nixos, nixos-unstable"`
 - channels(munksgaard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Originally reported in https://github.com/soegaard/sketching/issues/92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209660
