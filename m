From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: use pytestCheckHook & disable failing tests
Date: Mon, 28 Aug 2023 11:43:48 +0000
Message-ID: <251923.rc1307317869@nixpkgs.nixlore.dev>
In-Reply-To: <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
References: <251923@nixpkgs.nixlore.dev> <251923.patch.cdde96e75835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251923#discussion_r1307317869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -106,10 +106,31 @@ in buildPythonPackage rec {
>      typing-extensions
>    ];
>  
> -  checkPhase = ''
> +  checkPhase = let
> +    # https://github.com/numpy/numpy/issues/24548
> +    disabledTests = lib.optionals stdenv.isx86_32 [

Whats the difference to isi686 which I would have used. see https://github.com/NixOS/nixpkgs/blob/master/lib/systems/inspect.nix#L20-L21
