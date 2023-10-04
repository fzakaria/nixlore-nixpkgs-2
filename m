From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 16:19:21 +0000
Message-ID: <250792.rc1346147410@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1335140094@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1335140094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1346147410
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +        description = mdDoc "Structured client dameon configuration";
> +      };
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

> why are systemd services from the package included but not used? They are almost entirely overridden by the following systemd.services.

I misread `environment.systemPackages` as `systemd.packages`.

Should we use the upstream systemd files by `systemd.packages = [ cfg.package ]`?

> This provides access to the binaries for the user's convenience, including the certificate generator.

Makes senses.
