From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssmtp: add settings option
Date: Sun, 07 Jun 2020 01:33:53 +0000
Message-ID: <89662.rc436315520@nixpkgs.nixlore.dev>
In-Reply-To: <89662.rc436304629@nixpkgs.nixlore.dev>
References: <89662@nixpkgs.nixlore.dev> <89662.rc436304629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89662#discussion_r436315520
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -142,25 +142,28 @@ in
> [...]
> +      let
> +        toStr = value:
> +          if value == true then "YES"
> +          else if value == false then "NO"
> +          else builtins.toString value
> +        ;
> +      in
> +        pkgs.writeText "ssmtp.conf" (concatStringsSep "\n" (mapAttrsToList (key: value: "${key}=${toStr value}") cfg.settings));

And I thought this was a simple thing. Just add option for debug that wasn't there yet...
