From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.werkzeug,python3Packages.aiohttp,python3Packages.async-upnp-client: fix build; pythonPackages.urllib3: disable failing test
Date: Sat, 13 Mar 2021 08:17:26 +0000
Message-ID: <115564.rc593720080@nixpkgs.nixlore.dev>
In-Reply-To: <115564.rc593713687@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev> <115564.rc593713687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564#discussion_r593720080
X-GitHub-Login: FRidh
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

```
disabledTests = if stdenv.hostPlatform.isAarch64 then [  "test_connection_closed_on_read_timeout_preload_false" ] else null;
```
