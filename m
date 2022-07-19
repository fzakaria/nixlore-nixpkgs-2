From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert go 1.17 bumps because of outdated golang.org/x/sys
Date: Tue, 19 Jul 2022 21:18:28 +0000
Message-ID: <182106.rc924965576@nixpkgs.nixlore.dev>
In-Reply-To: <182106.patch.1131c38b3b9b@nixpkgs.nixlore.dev>
References: <182106@nixpkgs.nixlore.dev> <182106.patch.1131c38b3b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182106#discussion_r924965576
X-GitHub-Login: zowoq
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

Is there a reason we can't use https://github.com/wagoodman/dive/pull/402/commits/fe9411c414418d839a8638bb9a12ccfc892b5845?

If we can't for whatever reason it would be good if you opened a PR for this patch like you did for `noti`.
