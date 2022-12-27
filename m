From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Fix gratuitous rebuilds
Date: Tue, 27 Dec 2022 15:08:28 +0000
Message-ID: <207902.rc1057733931@nixpkgs.nixlore.dev>
In-Reply-To: <207902.rc1057422653@nixpkgs.nixlore.dev>
References: <207902@nixpkgs.nixlore.dev> <207902.rc1057422653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207902#discussion_r1057733931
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

Also, setting the `stateVersion` to match the current release is not necessarily the correct behavior here.  If you were to do that then any necessary migrations would never get applied if the user updates their `nixpkgs` pin in order to upgrade the builder.  The `stateVersion` is not supposed to change after the machine is deployed
