From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 21 Sep 2023 02:40:33 +0000
Message-ID: <254813.rc1332377699@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1332377699
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,178 @@
> [...]
> +      }: {
> +        inherit listen verbosity;
> +        public_key = publicKeyFile;
> +        secret_key = secretKeyFile;
> +        peers = map generatePeerConfig peers;
> +      };
> +      toml = pkgs.formats.toml {};
> +      configFile = toml.generate "config.toml" (recursiveUpdate (generateConfig cfg) cfg.extraConfig);

With a few adjustments, you can implement [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) more fully:

- Instead of standalone config options and `extraConfig`, put them all in a `settings` option defined as a [freeform module](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules).

- Keep options like `public_key` named as they are in the config file. You can still define them as explicit options inside the `settings` freeform module to give them a description and validate against their type.

- Pass the whole `settings` value to `toml.generate`.
