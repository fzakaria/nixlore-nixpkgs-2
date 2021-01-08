From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Fri, 08 Jan 2021 12:41:39 +0000
Message-ID: <108745.rc553921617@nixpkgs.nixlore.dev>
In-Reply-To: <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.patch.309e836c3348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r553921617
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
> @@ -0,0 +1,665 @@
> [...]
> +        the challenge response.
> +
> +        If you're using an HTTP-based challenge, you probably want to use the
> +        Pomerium-native autocert option instead.
> +      '';
> +    };
> +
> +    config = mkOption {

Maybe you should take a look at [RFC42](https://github.com/NixOS/rfcs/pull/42). Specifically, you could:
- call this option `settings`
- set the `type` to `(pkgs.formats.yaml {}).format`
- remove most, if not all options, in the submodule...
  - or use a freeform module option (though a high preference to simply removing all these options... wow!)
- include a link to upstream documentation on `config.yaml`
