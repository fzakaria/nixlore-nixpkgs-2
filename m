From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Sun, 23 May 2021 16:46:33 +0000
Message-ID: <120010.rc637572741@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc633996999@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc633996999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r637572741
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

I was thinking something a little bit more simple like [this](https://github.com/aanderse/nixpkgs/blob/cfad31a7310d1b3d1723f53598fd65f3a069bfd9/nixos/modules/services/networking/sozu.nix).

Note that you could still using a `freeformType` to provide restrictions around some options if needed, though it is likely just overhead that doesn't provide as much value in this case... most of the general configuration options are pretty self explanatory.
