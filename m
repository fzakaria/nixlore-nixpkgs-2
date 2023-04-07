From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Fri, 07 Apr 2023 20:15:47 +0000
Message-ID: <225152.c1500608831@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1500608831
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the build on `aarch64-darwin`:

```
$ nix build .#neovim-unwrapped .#neovim
$ ls
...
result   -> /nix/store/l160yrpx84lmxgm7djqvxab2n80lr5cr-neovim-0.9.0
result-1 -> /nix/store/fgjf4f0lvrwi6xvbyb10wfph2msai0q1-neovim-unwrapped-0.9.0
$ ./result/bin/nvim --version                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
NVIM v0.9.0
Build type: Release
LuaJIT 2.1.0-beta3
system vimrc file: "$VIM/sysinit.vim"
fall-back for $VIM: "/nix/store/fgjf4f0lvrwi6xvbyb10wfph2msai0q1-neovim-unwrapped-0.9.0/share/nvim"
...
```

> Failed to build on mine (M1 macbook pro), though:
> ```
> /nix/store/aj1qd82jb4pipx45pyx16rzbirx5fcza-make-shell-wrapper-hook/nix-support/setup-hook: line 115: /nix/store/29lay5mb4aj501fnxm2hxac12qhndz1w-neovim-0.9.0/bin/nvim-python3: Permission denied
> ```

Is it possible this might be caused by your configuration?
* https://discourse.nixos.org/t/help-needed-neovim-completions-fail-to-build/14223
* https://github.com/NixOS/nixpkgs/issues/137829
