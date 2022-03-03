From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CPack on Darwin can't handle CPACK_DMG_SLA_LANGUAGES (CoreServices missing)
Date: Thu, 03 Mar 2022 13:11:50 +0000
Message-ID: <162618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162618
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

[Our CMake packages](https://hydra.nixos.org/build/166589797/nixlog/1) are built without `CoreServices`.

> ```
> -- Looking for CoreServices/CoreServices.h
> -- Looking for CoreServices/CoreServices.h - not found
> CMake Warning at Source/CMakeLists.txt:1127 (message):
>   This compiler does not appear to support
> 
>     #include <CoreServices/CoreServices.h>
> 
>   Some CPack functionality may be limited.
> 
>   See CMakeFiles/CMakeError.log for details of the failure.
> ```
Like the warning suggests, this leads to some missing functionalities. Trying to `cpack` a project that sets [CPACK_DMG_SLA_LANGUAGES](https://cmake.org/cmake/help/v3.23/cpack_gen/dmg.html#variable:CPACK_DMG_SLA_LANGUAGES) will throw an error about the language being unknown, because [the code that handles locale -> language & region translation requires CoreServices](https://github.com/Kitware/CMake/blob/1ca83ae2bbf9e474c46b6ea094c5035420bbfd45/Source/CPack/cmCPackDragNDropGenerator.cxx#L593-L603).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a CMake project that uses CPack, the DragNDrop/Bundle generator and a license agreement + license language setting
i.e. https://github.com/tildearrow/furnace
```sh
nix-shell -p cmake pkg-config libsndfile fmt_8 zlib darwin.apple_sdk.frameworks.{Cocoa,AudioUnit,CoreAudio,CoreServices,ForceFeedback,OpenGL,AVFoundation}
# Configure with `cmake -DBUILD_GUI=ON -DSYSTEM_FMT=ON -DSYSTEM_LIBSNDFILE=ON -DSYSTEM_ZLIB=ON`
```
2. Run `cpack`

### Expected behavior
A clear and concise description of what you expected to happen.

A package gets generated without errors.

### Screenshots
If applicable, add screenshots to help explain your problem.

![Bildschirmfoto von 2022-03-03 13-42-30](https://user-images.githubusercontent.com/23431373/156567159-cd1b80a9-55ce-4b94-9df4-8f4a3afdb1d6.png)

### Additional context
n/a

### Notify maintainers
@ttuegel @lnl7

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
Mac:nixpkgs puna$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-darwin"`
- host os: `Darwin 17.7.0, macOS 10.13.6`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 2.5.1`
- channels(puna): `"nixpkgs-22.05pre357729.22dc22f8ced"`
- nixpkgs: `/Users/puna/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162618
