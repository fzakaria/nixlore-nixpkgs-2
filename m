From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: 2020f -> 2021a
Date: Thu, 03 Jun 2021 18:21:56 +0000
Message-ID: <125440.rc645030546@nixpkgs.nixlore.dev>
In-Reply-To: <125440.rc644843405@nixpkgs.nixlore.dev>
References: <125440@nixpkgs.nixlore.dev> <125440.rc644843405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125440#discussion_r645030546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-zoneinfo/default.nix b/pkgs/development/python-modules/backports-zoneinfo/default.nix
> @@ -16,19 +18,31 @@ buildPythonPackage rec {
> [...]
> +  ] ++ lib.optionals (pythonOlder "3.7") [
>      importlib-resources
>    ];
>  
>    pythonImportsCheck = [ "backports.zoneinfo" ];
>  
> +  preCheck = ''
> +    export PYTHONTZPATH=${pkgs.tzdata}/share/zoneinfo

Does this look better? https://github.com/NixOS/nixpkgs/pull/125440/commits/ec68123b8419a2fb9dab9c77106fb1e42b5f4663
