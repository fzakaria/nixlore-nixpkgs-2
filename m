From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alot: 0.9.1 -> 0.10
Date: Wed, 29 Sep 2021 08:22:48 +0000
Message-ID: <139603.rc718270666@nixpkgs.nixlore.dev>
In-Reply-To: <139603.patch.dbe566a1843b@nixpkgs.nixlore.dev>
References: <139603@nixpkgs.nixlore.dev> <139603.patch.dbe566a1843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139603#discussion_r718270666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
> @@ -35,11 +35,18 @@ buildPythonPackage rec {
> [...]
> -  # some twisted tests need the network (test_env_set... )
> -  doCheck = false;
>    postBuild = lib.optionalString withManpage "make -C docs man";
>  
> -  checkInputs =  [ gawk future mock gnupg procps ];
> +  doCheck = true;
> +  checkInputs = [ gawk future mock gnupg procps pytestCheckHook ];
> +  #checkPhase = "pytest";

```suggestion
  checkInputs = [ gawk future mock gnupg procps pytestCheckHook ];

```
