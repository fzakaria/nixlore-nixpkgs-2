From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 13:42:07 +0000
Message-ID: <101760.rc511967928@nixpkgs.nixlore.dev>
In-Reply-To: <101760.patch.7cea8833ebe5@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev> <101760.patch.7cea8833ebe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#discussion_r511967928
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
> @@ -11,14 +11,18 @@ buildPythonPackage rec {
> [...]
>      sed -i 's/keyring>=.*/keyring/' requirements.txt
>      sed -i 's/keyrings.alt>=.*/keyrings.alt/' requirements.txt
> +    sed -i 's/rich>=.*/rich/' requirements.txt
>    '';
>  
> -  checkInputs = [ mock nose ];
> -  propagatedBuildInputs = [ blessed keyring keyrings-alt lxml measurement python-dateutil requests six ];
> +  checkInputs = [ pytestCheckHook mock nose ];

Another matter of taste: I personally try to order these inputs by the phases they occur in. Following that `checkInputs` should occur further down and be grouped together with `disabledTests`, since both concern the checkPhase.
