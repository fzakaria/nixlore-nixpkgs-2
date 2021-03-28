From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Sun, 28 Mar 2021 04:11:10 +0000
Message-ID: <101218.rc602827482@nixpkgs.nixlore.dev>
In-Reply-To: <101218.rc602787524@nixpkgs.nixlore.dev>
References: <101218@nixpkgs.nixlore.dev> <101218.rc602787524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218#discussion_r602827482
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -31,19 +29,25 @@ let
> [...]
>        ${access}
>        ${trustAnchor}
> +    ${lib.optionalString (cfg.localControlSocketPath != null) ''
> +      remote-control:
> +        control-enable: yes
> +        control-interface: ${cfg.localControlSocketPath}
> +    ''}
>      ${cfg.extraConfig}

You can just begin a new `server:` block in `extraConfig`, at least I used to run a config like that.
