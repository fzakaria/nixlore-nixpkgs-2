From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyairvisual: drop asynctest
Date: Tue, 14 Feb 2023 13:07:51 +0000
Message-ID: <216198.rc1105800447@nixpkgs.nixlore.dev>
In-Reply-To: <216198.rc1104918466@nixpkgs.nixlore.dev>
References: <216198@nixpkgs.nixlore.dev> <216198.rc1104918466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216198#discussion_r1105800447
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
> @@ -38,8 +37,11 @@ buildPythonPackage rec {
>    ];
>  
>    nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkInputs = [

Everything these days should go into `nativeBuildInputs`, at least all occurrences of `checkInputs` in our documentation were replaced like that.
