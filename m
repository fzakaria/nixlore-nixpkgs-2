From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgs.dwarf-fortress-packages.dwarf-fortress-full` does not build on unstable
Date: Wed, 27 Apr 2022 05:30:01 +0000
Message-ID: <170572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170572
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See log below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `sudo nixos-rebuild switch --upgrade-all`

### Expected behavior
Should build.

### Additional context

Log:
```console
make[2]: *** [plugins/CMakeFiles/autogems.dir/build.make:76: plugins/CMakeFiles/autogems.dir/autogems.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1686: plugins/CMakeFiles/autogems.dir/all] Error 2
In file included from /build/source/plugins/buildingplan-planner.cpp:16:
/build/source/plugins/uicommon.h: In function 'std::string int_to_string(int)':
/build/source/plugins/uicommon.h:163:59: error: taking address of rvalue [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  163 |     return static_cast<ostringstream*>( &(ostringstream() << n) )->str();
      |                                          ~~~~~~~~~~~~~~~~~^~~~~
[…]
error: builder for '/nix/store/dick2v6psqpryw4a8qz625q6jzjad4wm-dfhack-base-0.47.05-r1.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/r3n2a4hidrxh6qn8y4lx15fackxiyqbx-dfhack-0.47.05-r1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f3cx1qn99azh7lkk9j35md44n5hcn6dv-dwarf-fortress-env-0.47.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c5a58xfzhkcyd8y0xa7yyb274gnz7088-dwarf-fortress-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w36lv1yygs67bc3ylkyyii91hvsdd180-dwarf-fortress-0.47.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z0fdqhsl9yv4wr8y0xqlkjgrlbl1w9wl-dwarf-fortress-full.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gpmp9wqr008lgvg8i5w1ld5f5c54s7m8-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/851dcij9q1mdshq8s1rdv2f7vacwg2jv-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7af7qy0igyk0fybvmgrbhbfc02a22ws1-nixos-system-big-22.05pre372658.6a323903ad0.drv' failed to build
```
### Notify maintainers
@Baughn @numinit

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre369988.1ffba9f2f68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre372658.6a323903ad0"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170572
