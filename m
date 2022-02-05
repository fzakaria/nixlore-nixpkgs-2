From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2106.1 -> 2111
Date: Sat, 05 Feb 2022 16:54:51 +0000
Message-ID: <149713.rc800076583@nixpkgs.nixlore.dev>
In-Reply-To: <149713.patch.beb568ccbdf1@nixpkgs.nixlore.dev>
References: <149713@nixpkgs.nixlore.dev> <149713.patch.beb568ccbdf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149713#discussion_r800076583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -99,57 +74,67 @@ let
> [...]
>  
>    dontUnpack = true;
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share/applications
> -    cp "${desktopItem}"/share/applications/* $out/share/applications/
> -    ln -s "${vmwareFHSUserEnv}/bin/vmware-view" "$out/bin/"
> +    cp ${desktopItem}/share/applications/* $out/share/applications/

Please use copyDesktopItems instead.
