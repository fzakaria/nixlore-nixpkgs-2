From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyairvisual: drop asynctest
Date: Tue, 14 Feb 2023 01:38:27 +0000
Message-ID: <216198.rc1105199356@nixpkgs.nixlore.dev>
In-Reply-To: <216198.rc1104918466@nixpkgs.nixlore.dev>
References: <216198@nixpkgs.nixlore.dev> <216198.rc1104918466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216198#discussion_r1105199356
X-GitHub-Login: NickCao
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

Time to ask the question that had been on my mind for a long time: should these *python* test deps in `nativeCheckInputs` or `checkInputs`? In some sense they are *linked* at test time, thus should be in `checkInputs`, just like why the runtime deps are in `buildInputs` (propagated), but the notion is just vague for python.
