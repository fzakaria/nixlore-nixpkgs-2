From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Mon, 10 Aug 2020 00:33:31 +0000
Message-ID: <94917.rc467648919@nixpkgs.nixlore.dev>
In-Reply-To: <94917.patch.f33329677676@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev> <94917.patch.f33329677676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#discussion_r467648919
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
> @@ -0,0 +1,169 @@
> [...]
> +          Useful to merge a file which is better kept out of the Nix store
> +          because it contains sensible data like <link linkend="opt-services.biboumi.settings">settings.password</link>.
> +        '';
> +        default = "/dev/null";
> +        example = "/run/keys/biboumi.cfg";
> +      };
> +
> +      openFirewall = mkDisableOption "opening of the identd port in the firewall";

All `openFirewall` options should be false by default such that the user consciously has to decide to open it, which might open their server to security problems. The only exception to this is `services.openssh.openFirewall`, whose default we can't change to `false` because it would lock so many people out of their systems, but ideally we would change this.
