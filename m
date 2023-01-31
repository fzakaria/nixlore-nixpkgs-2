From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Tue, 31 Jan 2023 22:27:06 +0000
Message-ID: <213862.c1411153401@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1411153401
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The M110 (chromiumBeta) patch phase currently fails with the following error (easy to fix, we just need to adapt the build expressions to some upstream changes):
```
patchPhase completed in 40 seconds
configuring
WARNING at the command-line "--args":1:605: Build argument has no effect.
blink_symbol_level=0 chrome_pgo_phase=0 clang_base_path="/nix/store/fbgm8dzw6v3z2yv7p4zmiv7n0cx5y1dc-clang-wrapper-14.0.6" clang_use_chrome_plugins=false custom_toolchain="//build/toolchain/linux/unbundle:default" disable_fieldtrial_testing_config=true enable_hangout_services_extension=true enable_nacl=false enable_widevine=true ffmpeg_branding="Chrome" google_api_key="AIzaSyDGi15Zwl11UNe6Y-5XW_upsfyw31qwZPI" host_toolchain="//build/toolchain/linux/unbundle:default" is_official_build=true link_pulseaudio=true proprietary_codecs=true rtc_use_pipewire=true symbol_level=0 system_wayland_scanner_path="/nix/store/z9hm1agx9r7hjzlz6grfb57l4rr2ns81-wayland-1.21.0-bin/bin/wayland-scanner" treat_warnings_as_errors=false use_cups=true use_gio=true use_gnome_keyring=false use_pulseaudio=true use_qt=false use_sysroot=false use_system_libwayland=true
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            ^-----------------------------------------------------------------------------------
The variable "system_wayland_scanner_path" was set as a build argument
but never appeared in a declare_args() block in any buildfile.

To view all possible args, run "gn args --list <out_dir>"

The build continued as if that argument was unspecified.

Done. Made 18355 targets from 3147 files in 8059ms
WARNING
Found gn WARNING, exiting nix build
error: builder for '/nix/store/xl8bbllmpx7scha2njwspy8kzhrhvnn5-chromium-unwrapped-110.0.5481.52.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ymy0mfggwbwbwii1k2djpxdj8kr370xz-chromium-beta-110.0.5481.52.drv' failed to build
```
