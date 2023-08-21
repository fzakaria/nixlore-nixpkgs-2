From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 13:44:16 +0000
Message-ID: <250349.rc1300133476@nixpkgs.nixlore.dev>
In-Reply-To: <250349.patch.dedc4085fc93@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev> <250349.patch.dedc4085fc93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300133476
X-GitHub-Login: fabaff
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

Please add links to the details of the patches, if possible. Without pointing to the upstream issues it's quite difficult to track the patches.
