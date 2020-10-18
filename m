From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.block-io: fix build
Date: Sun, 18 Oct 2020 20:52:44 +0000
Message-ID: <100768.rc507212023@nixpkgs.nixlore.dev>
In-Reply-To: <100768.rc506989717@nixpkgs.nixlore.dev>
References: <100768@nixpkgs.nixlore.dev> <100768.rc506989717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100768#discussion_r507212023
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -18,9 +19,11 @@ buildPythonPackage rec {
> [...]
>  
> +
>    preConfigure = ''
>      substituteInPlace setup.py \
> -      --replace "ecdsa==0.13" "ecdsa>=0.13"
> +      --replace "ecdsa==0.13" "ecdsa>=0.13" \
> +      --replace "base58==1.0.3" "base58>=1.0.3"
>    '';

good idea, I have done that
