From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Mon, 26 Sep 2022 12:10:11 +0000
Message-ID: <192667.rc979936537@nixpkgs.nixlore.dev>
In-Reply-To: <192667.patch.f0726dcd69ba@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.patch.f0726dcd69ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r979936537
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,44 @@
> [...]
> +      nix-direnv
> +    ];
> +
> +    environment.pathsToLink = [
> +      "/share/direnv"
> +    ];
> +
> +    environment.sessionVariables.DIRENV_CONFIG = "/run/current-system/sw/share/direnv";

As mentioned: This disallows user customization entirely, I think. 
Either we need a change to direnv to address this or we need a change here to give us the ability for the user to specify additional contents.
