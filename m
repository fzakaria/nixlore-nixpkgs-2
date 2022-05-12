From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Package only built component units
Date: Thu, 12 May 2022 12:32:37 +0000
Message-ID: <172652.rc871321988@nixpkgs.nixlore.dev>
In-Reply-To: <172652.rc871303321@nixpkgs.nixlore.dev>
References: <172652@nixpkgs.nixlore.dev> <172652.rc871303321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172652#discussion_r871321988
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -133,20 +133,27 @@ let
>  
>        # Slices / containers.
>        "slices.target"
> +    ] ++ (optionals systemd.withImportd [
> +      "systemd-importd.service"
> +    ]) ++ (optionals systemd.withMachined [

Thanks, but I'll leave those as-is for now as they're consistent with the existing `withCryptsetup` check (which you did not suggest changing) as well as the other `(optional[s] ...)` snippets.
