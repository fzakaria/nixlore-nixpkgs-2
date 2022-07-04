From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: unbreak on aarch64-darwin
Date: Mon, 04 Jul 2022 15:00:18 +0000
Message-ID: <176153.rc913083368@nixpkgs.nixlore.dev>
In-Reply-To: <176153.patch.cdaaedd8078e@nixpkgs.nixlore.dev>
References: <176153@nixpkgs.nixlore.dev> <176153.patch.cdaaedd8078e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176153#discussion_r913083368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -34,8 +34,10 @@ buildPythonPackage rec {
>    checkInputs = [
>      aiohttp
>      pytestCheckHook
> -    pyopenssl
>      psutil
> +  ] ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [
> +    # test dependency which is broken on aarch64-darwin
> +    pyopenssl

How much test coverage would be removed if we just disable it on all platforms? I would be fine with that because then we don't have the extra maintenance burden of having platform specific tests.
