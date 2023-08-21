From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 14:49:09 +0000
Message-ID: <250349.rc1300220699@nixpkgs.nixlore.dev>
In-Reply-To: <250349.rc1300133476@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev> <250349.rc1300133476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300220699
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dalle-mini/default.nix b/pkgs/development/python-modules/dalle-mini/default.nix
> @@ -24,8 +25,20 @@ buildPythonPackage rec {
>  
>    format = "setuptools";
>  
> -  buildInputs = [
> -    jaxlib
> +  # Those two patches are caused by changes in the latest jax versions
> +  patches = [
> +    ./fix-partitionspec-import.patch

The devs have decided to pin jax. As we cannot do that I went with writing this patch myself.
I made a better comment though. Is that OK for you ?
