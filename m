From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 14 Jan 2021 20:55:19 +0000
Message-ID: <105739.rc557693150@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc557376562@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc557376562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557693150
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -51,15 +51,17 @@ in
>  
>        settings = mkOption {
>          type = format.type;
> -        default = { };
> +        default = {
> +          # Agrees with `StateDirectory = "nomad"` set below.
> +          data_dir = "/var/lib/nomad";

See my [previous comment](https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557689413).

Additional to this you should add an `assertion` corresponding to `dropPrivileges` - the only possibility for `data_dir` is under `/var/lib` if `DynamicUser` is used.
