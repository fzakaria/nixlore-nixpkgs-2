From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix gratuitous rebuilds
Date: Tue, 27 Dec 2022 14:51:13 +0000
Message-ID: <207902.rc1057724281@nixpkgs.nixlore.dev>
In-Reply-To: <207902.rc1057422653@nixpkgs.nixlore.dev>
References: <207902@nixpkgs.nixlore.dev> <207902.rc1057422653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207902#discussion_r1057724281
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -93,7 +93,12 @@ in
> [...]
>        });
>  
> -  system.stateVersion = "22.05";
> +  system = {
> +    # To prevent gratuitous rebuilds on each change to Nixpkgs
> +    nixos.revision = null;
> +
> +    stateVersion = "22.05";

I can fix the `stateVersion`, but I feel like that should be a separate PR, which I'm happy to do afterwards
