From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2021.12 -> 2022.12.7
Date: Mon, 30 Jan 2023 11:14:28 +0000
Message-ID: <210155.c1408435535@nixpkgs.nixlore.dev>
In-Reply-To: <210155@nixpkgs.nixlore.dev>
References: <210155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210155#issuecomment-1408435535
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now on `master`:
> 
> ```shell
> error: undefined variable 'mesa_drivers'
> 
>        at /home/fab/.cache/nixpkgs-review/pr-213553/nixpkgs/pkgs/tools/networking/burpsuite/default.nix:32:5:
> 
>            31|     libxkbcommon
>            32|     mesa_drivers
>              |     ^
>            33|     nspr
> 
>        … while evaluating the attribute 'passAsFile'
> 
>        at /home/fab/.cache/nixpkgs-review/pr-213553/nixpkgs/pkgs/build-support/buildenv/default.nix:77:5:
> 
>            76|     # XXX: The size is somewhat arbitrary
>            77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
> [...]
> ```

What was the command you executed to get that error? I cannot reproduce this, `env NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#burpsuite` works fine for me after merge even on master.
