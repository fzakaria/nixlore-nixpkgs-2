From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: major upgrades
Date: Sun, 04 Apr 2021 11:13:53 +0000
Message-ID: <117452.rc606786453@nixpkgs.nixlore.dev>
In-Reply-To: <117452@nixpkgs.nixlore.dev>
References: <117452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117452#discussion_r606786453
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-smarttub/default.nix b/pkgs/development/python-modules/python-smarttub/default.nix
> @@ -26,7 +37,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      aiohttp
>      inflection
> -    pyjwt
> +    pyjwt'

Don't ever do this. What happens now is that within a closure, you can have two versions of pyjwt. This should absolutely not happen.

The solution is to override the python3 package set that home-assistant uses.
