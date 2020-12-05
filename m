From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [WIP] Wayfire package.
Date: Sat, 05 Dec 2020 13:04:17 +0000
Message-ID: <105970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It adds a wayfire package. The nixpkgs-wayland overlay only adds the compositor so it needs some more packages like.
- wf-shell.
- wayfire-plugins-extra.
- wcm.
To provide a desktop experience with wayfire.
We can also add modules for wayfire.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Right now icons are missing but everything else seems to run fine. ~~Also I used the lastest commits because the wcm package needed the wf-config submodule to be at 0.6 but the latest release had 0.5 and the build was failing.~~ (Using the stable release now).

~~The build for wayfire-plugins-extra build is failing with this warning~~ (Not including the wayfire-plugins-extra)
```
glibPreInstallPhase
installing
install flags: install
[0/1] Installing files. ersion: 0.56.0
Installing subprojects/dbus/libdbus_interface.so to /nix/store/1s0krsi0bpv42xk4w04851rmz6shnwfh-wayfire-8aa8260972edaba6d237e1a61217a4d2303edc3e/lib/wayfire
Traceback (most recent call last):
  File "/nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/mesonmain.py", line 140, in run
    return options.run_func(options)
  File "/nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 554, in run
    installer.do_install(datafilename)
  File "/nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 372, in do_install
    self.install_targets(d)
  File "/nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 482, in install_targets
    file_copied = self.do_copyfile(fname, outname, makedirs=(d.dirmaker, outdir))
  File "/nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 278, in do_copyfile
    shutil.copy2(from_file, to_file)
  File "/nix/store/fzgk230riagc58n8w1fa41ngs723pzpb-python3-3.8.6/lib/python3.8/shutil.py", line 432, in copy2
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/fzgk230riagc58n8w1fa41ngs723pzpb-python3-3.8.6/lib/python3.8/shutil.py", line 261, in copyfile
    with open(src, 'rb') as fsrc, open(dst, 'wb') as fdst:
PermissionError: [Errno 13] Permission denied: '/nix/store/1s0krsi0bpv42xk4w04851rmz6shnwfh-wayfire-8aa8260972edaba6d237e1a61217a4d2303edc3e/lib/wayfire/libdbus_interface.so'
FAILED: meson-install 
/nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
builder for '/nix/store/246s2knhdwlkyq13mhwm11xkbnw3iplm-wayfire-plugins-extra-b2036fc4e5935bf459b1779b89b59a73be92da9f.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 278, in do_copyfile
      shutil.copy2(from_file, to_file)
    File "/nix/store/fzgk230riagc58n8w1fa41ngs723pzpb-python3-3.8.6/lib/python3.8/shutil.py", line 432, in copy2
      copyfile(src, dst, follow_symlinks=follow_symlinks)
    File "/nix/store/fzgk230riagc58n8w1fa41ngs723pzpb-python3-3.8.6/lib/python3.8/shutil.py", line 261, in copyfile
      with open(src, 'rb') as fsrc, open(dst, 'wb') as fdst:
  PermissionError: [Errno 13] Permission denied: '/nix/store/1s0krsi0bpv42xk4w04851rmz6shnwfh-wayfire-8aa8260972edaba6d237e1a61217a4d2303edc3e/lib/wayfire/libdbus_interface.so'
  FAILED: meson-install 
  /nix/store/p5v5i9zyaysw9ncvsrqjks92j2j4bcly-meson-0.56.0/bin/meson install --no-rebuild
  ninja: build stopped: subcommand failed.

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105970
base-commit: a6e78f015cda426447ee0771377c4a810d366988
