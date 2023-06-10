From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgdiplus: 6.0.5 -> 6.1
Date: Sat, 10 Jun 2023 02:57:21 +0000
Message-ID: <236930.c1585438825@nixpkgs.nixlore.dev>
In-Reply-To: <236930@nixpkgs.nixlore.dev>
References: <236930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236930#issuecomment-1585438825
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openra_2019.mods.*` is failing for me on nixos-unstable too (seems to be introduced in #220888, cc @mdarocha).

nix build nixpkgs/nixos-unstable#openraPackages_2019.mods.ca
```
error: builder for '/nix/store/2np4cz76za9pp84ad7dfgvd8yjxr7caf-openra_2019-ca-96.git.fc3cf0b.drv' failed with exit code 1;
last 10 log lines:
> make: Leaving directory '/build/source/engine'
>
> Builder called die: Cannot wrap '/nix/store/frw38yvw80xhhdsrapwvk7n1yai6r8cw-openra_2019-ca-96.git.fc3cf0b/lib/openra-ca/launch-game.sh' because it is not an executable file
> Backtrace:
> 7 assertExecutable /nix/store/zdnrid1nlxqg78g6yy7n90l34rlqmlna-make-shell-wrapper-hook/nix-support/setup-hook
> 213 wrapProgramShell /nix/store/zdnrid1nlxqg78g6yy7n90l34rlqmlna-make-shell-wrapper-hook/nix-support/setup-hook
> 208 wrapProgram /nix/store/zdnrid1nlxqg78g6yy7n90l34rlqmlna-make-shell-wrapper-hook/nix-support/setup-hook
> 1612 genericBuild /nix/store/74l4x6m97bvry7ccxv51h952ayvg2j46-stdenv-linux/setup
> 6 main /nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh
```
`python*Packages.pythonnet` currently fails even on 23.05 release branch.

`snapdragon-profiler` requires a manual prefetch for store path, see [pkgs/tools/graphics/snapdragon-profiler/default.nix](https://github.com/NixOS/nixpkgs/blob/81ed90058a851eb73be835c770e062c6938c8a9e/pkgs/tools/graphics/snapdragon-profiler/default.nix#L19-L22).
