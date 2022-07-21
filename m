From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert go 1.17 bumps because of outdated golang.org/x/sys
Date: Thu, 21 Jul 2022 15:19:34 +0000
Message-ID: <182106.rc926813934@nixpkgs.nixlore.dev>
In-Reply-To: <182106.rc924965576@nixpkgs.nixlore.dev>
References: <182106@nixpkgs.nixlore.dev> <182106.rc924965576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182106#discussion_r926813934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dive/default.nix b/pkgs/development/tools/dive/default.nix
> @@ -11,7 +11,11 @@ buildGoModule rec {
>      sha256 = "sha256-1pmw8pUlek5FlI1oAuvLSqDow7hw5rw86DRDZ7pFAmA=";
>    };
>  
> -  vendorSha256 = "sha256-0gJ3dAPoilh3IWkuesy8geNsuI1T0DN64XvInc9LvlM=";
> +  patches = [
> +    ./update-x-sys.patch

Didn't search for patches but we can use that one.
