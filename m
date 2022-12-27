From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix gratuitous rebuilds
Date: Tue, 27 Dec 2022 03:42:34 +0000
Message-ID: <207902.rc1057422653@nixpkgs.nixlore.dev>
In-Reply-To: <207902.patch.474198f80850@nixpkgs.nixlore.dev>
References: <207902@nixpkgs.nixlore.dev> <207902.patch.474198f80850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207902#discussion_r1057422653
X-GitHub-Login: zowoq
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

This is how the nixos tests set stateVersion, can we do the same here?

https://github.com/NixOS/nixpkgs/blob/7c782c9bc1a7db059d98d4a5e444cd9fe5079037/nixos/modules/testing/test-instrumentation.nix#L134
