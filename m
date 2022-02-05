From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ungoogled-chromium: inherit upstream's build flags
Date: Sat, 05 Feb 2022 19:35:32 +0000
Message-ID: <158270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158270
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The build currently fails due to the deprecated `enable_nacl_nonsfi` flag being passed as a GN argument when building ungoogled-chromium.

I thought it would be best to just read the build arguments from [ungoogled-chromium's flags.gn file](https://github.com/Eloston/ungoogled-chromium/blob/master/flags.gn) to make sure the build flags are always up to date and apply to our build.

Any feedback would be appreciated!

#
Last lines of build log from Hydra
```
configuring
WARNING at the command-line "--args":1:293: Build argument has no effect.
blink_symbol_level=0 chrome_pgo_phase=0 clang_use_chrome_plugins=false custom_toolchain="//build/toolchain/linux/unbundle:default" disable_fieldtrial_testing_config=true enable_hangout_services_extension=false enable_js_type_check=false enable_mdns=false enable_nacl=false enable_nacl_nonsfi=false enable_one_click_signin=false enable_reading_list=false enable_remoting=false enable_reporting=false enable_service_discovery=false enable_widevine=true exclude_unwind_tables=true ffmpeg_branding="Chrome" google_api_key="" google_default_client_id="" google_default_client_secret="" host_toolchain="//build/toolchain/linux/unbundle:default" is_official_build=true link_pulseaudio=true proprietary_codecs=true rtc_use_pipewire=true safe_browsing_mode=0 symbol_level=0 system_wayland_scanner_path="/nix/store/71jjmysnf18y4gwhwyhwx8hb6qhkvwn0-wayland-1.20.0/bin/wayland-scanner" treat_warnings_as_errors=false use_cups=true use_gio=false use_gnome_keyring=false use_official_google_api_keys=false use_pulseaudio=true use_sysroot=false use_unofficial_version_number=false
                                                                                                                                                                                                                                                                                                    ^----
The variable "enable_nacl_nonsfi" was set as a build argument
but never appeared in a declare_args() block in any buildfile.

To view all possible args, run "gn args --list <out_dir>"

The build continued as if that argument was unspecified.

Done. Made 16628 targets from 2784 files in 7866ms
WARNING
Found gn WARNING, exiting nix build
```
https://hydra.nixos.org/build/166608926/nixlog/1

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158270
base-commit: 6e73c0de7d336e0420710b27e20720e9b1990c21
