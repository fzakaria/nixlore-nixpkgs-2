From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Wed, 26 Jul 2023 12:59:05 +0000
Message-ID: <237978.c1651757209@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1651757209
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running nixpkgs unstable, and today I wan't even able to open VSCode at all.

```
$ coredumpctl
TIME                          PID  UID GID SIG     COREFILE EXE                                                                        SIZE
Wed 2023-07-26 14:49:46 CEST 1894 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code  8.8M
Wed 2023-07-26 14:49:48 CEST 2073 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code  9.2M
Wed 2023-07-26 14:49:50 CEST 2403 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code 11.3M
Wed 2023-07-26 14:49:53 CEST 2670 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code  9.2M
Wed 2023-07-26 14:49:55 CEST 2932 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code 11.9M
Wed 2023-07-26 14:49:56 CEST 3190 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code 10.8M
Wed 2023-07-26 14:51:03 CEST 4906 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code  9.2M
Wed 2023-07-26 14:51:42 CEST 5434 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code 11.6M
Wed 2023-07-26 14:54:23 CEST 7493 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code  9.2M
Wed 2023-07-26 14:54:27 CEST 7923 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code  8.6M
Wed 2023-07-26 14:55:01 CEST 8642 1000 100 SIGSEGV present  /nix/store/jdivj71bpvszfmxz88yj074jy2iwfbxf-vscode-1.80.0/lib/vscode/code  9.1M
```

As mentinoed by @SebTM , running vscode in xwayland (by disabling NIXOS_OZONE_WL works). Another workaround is opening code into a different folder via the CLI (code /some/path). I guess the saved state of the previous sessions makes the app crash, while opening a different editor "resets" this state.

```
$ code --version
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
1.80.0
660393deaaa6d1996740ff4880f1bad43768c814
x64
```

I'm on Hyprland, if that matters
