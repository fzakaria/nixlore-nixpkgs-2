From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.werkzeug,python3Packages.aiohttp,python3Packages.async-upnp-client: fix build; pythonPackages.urllib3: disable failing test
Date: Sat, 13 Mar 2021 15:42:51 +0000
Message-ID: <115564.rc593766115@nixpkgs.nixlore.dev>
In-Reply-To: <115564.rc593713687@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev> <115564.rc593713687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564#discussion_r593766115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -46,6 +46,10 @@ buildPythonPackage rec {
>      trustme
>    ];
>  
> +  disabledTests = [
> +    "test_connection_closed_on_read_timeout_preload_false"

I build urrlib3 on amd64 with --check and this was required to build the tests. I don't think we get around the mass rebuild.
