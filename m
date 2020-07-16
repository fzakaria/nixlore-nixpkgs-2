From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Thu, 16 Jul 2020 23:46:51 +0000
Message-ID: <91758.rc456139231@nixpkgs.nixlore.dev>
In-Reply-To: <91758.rc456138992@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev> <91758.rc456138992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#discussion_r456139231
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -1,78 +1,92 @@
> [...]
> -      --prefix PATH : ${lib.makeBinPath [ python ]}
> +    #Install completions
> +    mkdir -p $out/etc/bash_completion.d
> +    ln -s ${bloop-bash} $out/etc/bash_completion.d/bloop
> +    mkdir -p $out/share/zsh/site-functions
> +    ln -s ${bloop-zsh} $out/share/zsh/site-functions/_bloop
> +    mkdir -p $out/usr/share/fish/vendor_completions.d/
> +    ln -s ${bloop-fish} $out/usr/share/fish/vendor_completions.d/bloop.fish

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-91758-4]$ tree ./result/share/
./result/share/
├── bash-completion
│   └── completions
│       └── bloop
├── fish
│   └── vendor_completions.d
│       └── bloop.fish
└── zsh
    └── site-functions
        └── _bloop
```
