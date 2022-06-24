From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 04:00:22 +0000
Message-ID: <178052.rc905697327@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r905697327
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
> @@ -0,0 +1,135 @@
> [...]
> +        type = types.lines;
> +        default = "";
> +        description = ''
> +          Contents for the TOML Polaris config, applied each time it starts.
> +          An example may be found here:
> +          <link xlink:href="https://github.com/agersant/polaris/blob/374d0ca56fc0a466d797a4b252e2078607476797/test-data/config.toml">test-config.toml</link>
> +        '';
> +      };

It'd be nice if you instead used a `settings` attribute using `pkgs.formats.toml` see https://github.com/NixOS/nixpkgs/blob/a6ed92b0440128220e6c50ac65a0299996b7cdfb/nixos/doc/manual/development/settings-options.section.md and https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md (specifically how to do freeform modules)
