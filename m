From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 13 Dec 2022 10:56:51 +0000
Message-ID: <175649.c1348184557@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1348184557
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plausible explanation: `ronn` [passes](https://github.com/NixOS/nixpkgs/blob/84575b0bd882be979516f4fecfe4d7c8de8f6a92/pkgs/development/tools/ronn/default.nix#L7-L10) a variable named `env` to the builder, which overwrites the structured [`env`](https://github.com/NixOS/nixpkgs/commit/238a6053c43f7ac2e3dcc3d3c7f29f1e0c0be589#diff-282a02cc3871874f16401347d8fadc90d59d7ab11f6a99eaa5173c3867e1a160R301) that setup.sh is [supposed](https://github.com/NixOS/nixpkgs/commit/238a6053c43f7ac2e3dcc3d3c7f29f1e0c0be589#diff-7c7ca80928136cfc73a02d5b28350bd900e331d6d304857053ffc9f7beaad576R337) to operate on:

```bash
$ env=/nix/foo
$ echo "${!env[@]}"
0
$ for envVar in "${!env[@]}"; do declare -x "$envVar=${env[$envVar]}"; done
bash: declare: `0=/nix/foo': not a valid identifier
```

Proposed fix: use `__env` instead of `env` since this is an internal thing. (If Nix doesn't pass along `__`-prefixed variables, then use `structured_env` or whatever)
