From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: patch for updated dep
Date: Mon, 28 Jun 2021 21:50:07 +0000
Message-ID: <128530.rc660139719@nixpkgs.nixlore.dev>
In-Reply-To: <128530.rc660137604@nixpkgs.nixlore.dev>
References: <128530@nixpkgs.nixlore.dev> <128530.rc660137604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128530#discussion_r660139719
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trezor/default.nix b/pkgs/development/python-modules/trezor/default.nix
> @@ -33,6 +33,11 @@ buildPythonPackage rec {
>      sha256 = "0r0j0y0ii62ppawc8qqjyaq0fkmmb0zk1xb3f9navxp556w2dljv";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'click>=7,<8' 'click>=7,<9'

https://github.com/trezor/trezor-firmware/issues/1682
