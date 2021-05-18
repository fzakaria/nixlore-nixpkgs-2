From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Tue, 18 May 2021 02:42:01 +0000
Message-ID: <120010.rc633996999@nixpkgs.nixlore.dev>
In-Reply-To: <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r633996999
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

Are all of these options required? It seems like some people might **not** want to include some of these options into their configuration from the description. I would suggest you go for a more minimal approach here (less typed options) and fill in values in the `config` if needed.
