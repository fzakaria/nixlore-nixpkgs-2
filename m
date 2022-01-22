From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygraphviz: 1.7 -> 1.8
Date: Sat, 22 Jan 2022 14:53:02 +0000
Message-ID: <156114.rc790150113@nixpkgs.nixlore.dev>
In-Reply-To: <156114.patch.43610e23cc7e@nixpkgs.nixlore.dev>
References: <156114@nixpkgs.nixlore.dev> <156114.patch.43610e23cc7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156114#discussion_r790150113
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
> @@ -36,9 +36,13 @@ buildPythonPackage rec {
>    checkInputs = [ pytest ];
>  
>    checkPhase = ''
> +    runHook preCheck
>      pytest --pyargs pygraphviz
> +    runHook postCheck

This could probably use `pytestCheckHook` couldn't it?
