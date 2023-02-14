From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyairvisual: drop asynctest
Date: Tue, 14 Feb 2023 13:17:40 +0000
Message-ID: <216198.rc1105811842@nixpkgs.nixlore.dev>
In-Reply-To: <216198.rc1104918466@nixpkgs.nixlore.dev>
References: <216198@nixpkgs.nixlore.dev> <216198.rc1104918466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216198#discussion_r1105811842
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

https://github.com/NixOS/nixpkgs/blob/633891ec46d41b4461945fa7a06b2a329313850a/doc/stdenv/stdenv.chapter.md?plain=1#L142-L144

I think we don't run into the `checkInputs` use case often, since we usually substitute native library calls.
