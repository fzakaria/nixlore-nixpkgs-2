From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: simplify config guards
Date: Mon, 25 Oct 2021 07:25:42 +0000
Message-ID: <133220.rc735323138@nixpkgs.nixlore.dev>
In-Reply-To: <133220.patch.e98be7a7ec2b@nixpkgs.nixlore.dev>
References: <133220@nixpkgs.nixlore.dev> <133220.patch.e98be7a7ec2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133220#discussion_r735323138
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -196,44 +196,28 @@ in
>          etc."fish/config.fish".text = ''
>          # /etc/fish/config.fish: DO NOT EDIT -- this file has been generated automatically.
>  
> -        # if we haven't sourced the general config, do it
> -        if not set -q __fish_nixos_general_config_sourced
> -          ${sourceEnv "shellInit"}
> +        # Only execute this file once per shell.
> +        set -q __fish_nixos_config_sourced; and exit

note for potential reviewers:
```fish
exit --help
```
```If exit is called while sourcing a file (using the source builtin) the rest of the file will be skipped, but the shell itself will not exit.```
