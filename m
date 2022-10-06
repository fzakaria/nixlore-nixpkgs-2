From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Thu, 06 Oct 2022 00:37:31 +0000
Message-ID: <191231.rc988457074@nixpkgs.nixlore.dev>
In-Reply-To: <191231.patch.4b060d7bb940@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.patch.4b060d7bb940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r988457074
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/birdsitelive.nix b/nixos/modules/services/web-apps/birdsitelive.nix
> @@ -0,0 +1,448 @@
> [...]
> +      };
> +    };
> +
> +    systemd.services.birdsitelive = {
> +      confinement = {
> +        enable = true;
> +        packages = with pkgs; [ dotnetCorePackages.aspnetcore_3_1 ];
> +      };

We don't use `confinement` in NixOS modules. There has never been consensus to use this and it is a very large shift that would require agreement to start pushing out in our modules. Please remove.
