From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ctop: init
Date: Tue, 26 Jul 2022 22:56:11 +0000
Message-ID: <183032.rc930476625@nixpkgs.nixlore.dev>
In-Reply-To: <183032.patch.620b8a2ff086@nixpkgs.nixlore.dev>
References: <183032@nixpkgs.nixlore.dev> <183032.patch.620b8a2ff086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183032#discussion_r930476625
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ctop.nix b/nixos/modules/programs/ctop.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [
> +      cfg.package
> +    ];
> +  };

this doesn't really justify using a module over just adding the package to `systemPackages` in the main config. a program module would be justified if other setup was necessary to use ctop, eg adding setuid wrappers or other system-wide config.
