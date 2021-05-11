From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Tue, 11 May 2021 21:23:01 +0000
Message-ID: <120010.rc630549793@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc629263280@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc629263280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r630549793
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,303 @@
> [...]
> +    ];
> +
> +    users.users.sozu = {
> +      description = "Sozu Daemon User";
> +      isSystemUser = true;
> +    };
> +
> +    systemd.services.sozu = {

I realized this is likely the expected behavior because you're not passing a static path to the configuration file. Actually the same thing exists with the `httpd` module currently... I should fix that.
