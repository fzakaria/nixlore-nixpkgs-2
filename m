From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix gratuitous rebuilds
Date: Tue, 27 Dec 2022 03:42:32 +0000
Message-ID: <207902.rc1057422644@nixpkgs.nixlore.dev>
In-Reply-To: <207902.patch.474198f80850@nixpkgs.nixlore.dev>
References: <207902@nixpkgs.nixlore.dev> <207902.patch.474198f80850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207902#discussion_r1057422644
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -93,7 +93,12 @@ in
>          };
>        });
>  
> -  system.stateVersion = "22.05";
> +  system = {
> +    # To prevent gratuitous rebuilds on each change to Nixpkgs
> +    nixos.revision = null;

Does it matter if this is null instead of a string?

https://github.com/NixOS/nixpkgs/blob/70c476bbf7e1e33d771837bab6c50fca4d73c7f0/pkgs/top-level/release.nix#L11

https://github.com/NixOS/nixpkgs/blob/e09e6d6f62314754f5ed578bd6ffa8e292a821fc/pkgs/test/nixos-functions/default.nix#L16
