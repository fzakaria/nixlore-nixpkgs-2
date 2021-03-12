From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Fri, 12 Mar 2021 11:42:25 +0000
Message-ID: <115841.rc593111276@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.4399eede42a3@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.4399eede42a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r593111276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -24,7 +24,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ udev libuuid thin-provisioning-tools libaio ];
> +  buildInputs = [ libuuid thin-provisioning-tools libaio ]
> +                ++ lib.optional (!stdenv.hostPlatform.isMusl) [ udev ];

```
checking whether gcc accepts -Wjump-misses-init flag... yes                                                                                                         [20/45514]checking whether gcc accepts -Wclobbered flag... yes                                                                                                                          checking whether gcc accepts -Wsync-nand flag... yes                                                                                                                          checking for C optimisation flag... -O2                                                                                                                                       checking whether to gather gcov profiling data... no                                                                                                                          checking whether to enable valgrind awareness of pools... no                                                                                                                  checking pkg-config is at least version 0.9.0... yes                                                                                                                          checking for PKGCONFIGINIT... no                                                                                                                                              pkg-config initialized                                                                                                                                                        checking for VALGRIND... no                                                                                                                                                   checking whether to use device-mapper... yes                                                                                                                                  checking whether to build lvmpolld... no                                                                                                                                      checking whether to build lvmlockdsanlock... no                                                                                                                               checking whether to build lvmlockddlm... no                                                                                                                                   checking whether to build lvmlockddlmcontrol... no                                                                                                                            checking whether to build lvmlockd... no                                                                                                                                      checking whether to build dmfilemapd... no                                                                                                                                    checking whether to build notifydbus... no                                                                                                                                    checking for BLKID... yes                                                                                                                                                     checking whether to enable libblkid detection of signatures when wiping... yes                                                                                                checking for SYSTEMD... no                                                                                                                                                    checking whether to use udev-systemd protocol for jobs in background... no
checking whether to enable synchronisation with udev processing... yes
checking for UDEV... no
configure: error: Package requirements (libudev >= 143) were not met:

No package 'libudev' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables UDEV_CFLAGS
and UDEV_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
```

When I revert this hunk it configures again.
