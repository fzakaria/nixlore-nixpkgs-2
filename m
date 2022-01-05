From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Wed, 05 Jan 2022 01:20:52 +0000
Message-ID: <153432.rc778488397@nixpkgs.nixlore.dev>
In-Reply-To: <153432.patch.55bdd80caff6@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev> <153432.patch.55bdd80caff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#discussion_r778488397
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -47,22 +29,25 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> +  disabledTests = [
> +    "testCombinedTools"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "test_block"
> +    "test_config_server"
> +  ];

When disabling tests add a comment that shows the reason.
