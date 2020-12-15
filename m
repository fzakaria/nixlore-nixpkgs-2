From: "schvabodka-man" <schvabodka-man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RPCS3 not building
Date: Tue, 15 Dec 2020 08:28:09 +0000
Message-ID: <106955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106955
X-GitHub-Login: schvabodka-man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hello, i can't install rpcs3 on nixos unstable. When rpcs3 is building i'm getting error that it lacks nvidia cuda library headers on build.

**To Reproduce**
Just install rpcs3

**Expected behavior**
rpcs3 builds and isntalls correctly.

**Screenshots**

This is error i got on build:
`CMake Error at rpcs3/cmake_modules/cotire.cmake:2374 (file):
  Error evaluating generator expression:

    $<COMPILE_LANG_AND_ID:CUDA,NVIDIA>

  $<COMPILE_LANG_AND_ID:lang,id> may only be used with binary targets to
  specify include directories, compile definitions, and compile options.  It
  may not be used with the add_custom_command, add_custom_target, or
  file(GENERATE) commands.
Call Stack (most recent call first):
  rpcs3/cmake_modules/cotire.cmake:2993 (cotire_generate_target_script)
  rpcs3/cmake_modules/cotire.cmake:3383 (cotire_process_target_language)
  rpcs3/cmake_modules/cotire.cmake:3567 (cotire_target)
  rpcs3/Emu/CMakeLists.txt:425 (cotire)

CMake Error at rpcs3/cmake_modules/cotire.cmake:2374 (file):
  Error evaluating generator expression:

    $<COMPILE_LANG_AND_ID:CUDA,NVIDIA>

  $<COMPILE_LANG_AND_ID:lang,id> may only be used with binary targets to
  specify include directories, compile definitions, and compile options.  It
  may not be used with the add_custom_command, add_custom_target, or
  file(GENERATE) commands.
Call Stack (most recent call first):
  rpcs3/cmake_modules/cotire.cmake:2993 (cotire_generate_target_script)
  rpcs3/cmake_modules/cotire.cmake:3383 (cotire_process_target_language)
  rpcs3/cmake_modules/cotire.cmake:3567 (cotire_target)
  rpcs3/Emu/CMakeLists.txt:425 (cotire)
`
**Notify maintainers**

@abbradar @nocent

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 21.03pre257780.e9158eca70a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a"`
 - channels(ivan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:rpcs3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106955
