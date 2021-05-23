From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Sun, 23 May 2021 16:48:55 +0000
Message-ID: <120010.rc637573040@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc633996999@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc633996999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r637573040
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,479 @@
> [...]
> +      default = {};
> +      description = ''
> +        Global settings that will be parsed into Sozu's <literal>config.toml</literal>.
> +        Documentation <link xlink:href="https://github.com/sozu-proxy/sozu/blob/master/doc/configure.md">here</link>.
> +      '';
> +      type = types.submodule {
> +
> +        options = {

Also worth mentioning is the removal of the `configFile` option. This complicates things because `restartTriggers` stops working and the module becomes pretty much worthless. You can't reference anything out of `settings` anymore because it might be wrong.

I think the solution to having users use `toml` natively is `builtins.fromToml`, perhaps. Maybe `services.sozu.settings = builtins.fromToml /path/to/my/config.toml;`.
