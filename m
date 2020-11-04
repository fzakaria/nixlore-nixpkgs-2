From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pandas: 1.1.1 -> 1.1.4 & cleanup
Date: Wed, 04 Nov 2020 22:49:03 +0000
Message-ID: <98162.rc517677094@nixpkgs.nixlore.dev>
In-Reply-To: <98162.rc517600042@nixpkgs.nixlore.dev>
References: <98162@nixpkgs.nixlore.dev> <98162.rc517600042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98162#discussion_r517677094
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -123,19 +129,17 @@ in buildPythonPackage rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      # https://github.com/pandas-dev/pandas/issues/14866
>      # pandas devs are no longer testing i686 so safer to assume it's broken
>      broken = stdenv.isi686;
>      homepage = "https://pandas.pydata.org/";
> +    changelog = "https://pandas.pydata.org/docs/whatsnew/index.html";

In general, my preference order of operations when adding changelogs to existing packages has been:
1. Generic user-facing changelog (less likely to break), e.g. on readthedocs/whichever site
2. Version-specific link, user-facing
3. GitHub release, populated with version number
4. Some other changelog if I can find it.

Hence I chose 1 here.
