From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Sun, 03 Sep 2023 02:28:34 +0000
Message-ID: <242098.rc1314071741@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1269891427@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1269891427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1314071741
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -49,22 +79,30 @@ in
> [...]
> +    # it when empty.
>      environment.sessionVariables = {
>        NIX_PATH = cfg.nixPath;
>      };
>  
> -    system.activationScripts.nix-channel = stringAfter [ "etc" "users" ]
> -      ''
> +    nix.settings.nix-path = mkIf (! cfg.channel.enable) (mkDefault "");

> I don't think so. The point of this is one really _doesn't want_ to use a populated `NIX_PATH`

Kind of debatable, IMO. Feels like you're assuming that disabling channels automatically implies that:

- The person is using flakes
- The person wants to use a PURE flake workflow everywhere.

The reality is that:
- nixpkgs is kind of special
- You can use --impure with flakes
- Some people may want a more "it just works" sort of thing with certain types of commands/ and /or the ability to build their system against a flake and then have all other commands use the same version of nixpkgs that their system was built against, or maybe still allow the NIX_PATH variable to take effect.
