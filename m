From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: patch for updated dep
Date: Mon, 28 Jun 2021 21:45:34 +0000
Message-ID: <128530.rc660137604@nixpkgs.nixlore.dev>
In-Reply-To: <128530.patch.6edeec2b73dd@nixpkgs.nixlore.dev>
References: <128530@nixpkgs.nixlore.dev> <128530.patch.6edeec2b73dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128530#discussion_r660137604
X-GitHub-Login: dotlambda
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

Is there an upstream issue or PR requesting this change? If not you should file one.
