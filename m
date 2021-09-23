From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Thu, 23 Sep 2021 12:35:08 +0000
Message-ID: <139142.rc714749723@nixpkgs.nixlore.dev>
In-Reply-To: <139142.patch.d75d8ab0b95b@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev> <139142.patch.d75d8ab0b95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#discussion_r714749723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
> @@ -42,18 +45,21 @@ buildPythonPackage rec {
> [...]
> -  ] ++ lib.optional (pythonOlder "3.4") pathlib;
> +    wasabi
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    typing-extensions
> +  ];
>  
>    checkInputs = [
>      pytest

Can we activate tests?
