From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix gratuitous rebuilds
Date: Tue, 27 Dec 2022 11:47:47 +0000
Message-ID: <207902.rc1057632179@nixpkgs.nixlore.dev>
In-Reply-To: <207902.rc1057422653@nixpkgs.nixlore.dev>
References: <207902@nixpkgs.nixlore.dev> <207902.rc1057422653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207902#discussion_r1057632179
X-GitHub-Login: roberth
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

Here's how to avoid `stateVersion`
 - #207958
