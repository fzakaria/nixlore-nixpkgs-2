From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diskcache: 5.1.0 -> 5.2.1, python3Packages.pandas: 1.2.2 -> 1.2.3
Date: Wed, 03 Mar 2021 13:06:16 +0000
Message-ID: <114473.rc586400381@nixpkgs.nixlore.dev>
In-Reply-To: <114473.patch.7274dc66d1a3@nixpkgs.nixlore.dev>
References: <114473@nixpkgs.nixlore.dev> <114473.patch.7274dc66d1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114473#discussion_r586400381
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -55,51 +62,47 @@ buildPythonPackage rec {
> [...]
>  
> -  checkInputs = [ pytestCheckHook glibcLocales hypothesis ];
> +  checkInputs = [
> +    glibcLocales
> +    hypothesis
> +    jinja2
> +    pytest-asyncio
> +    pytest-xdist

Adding xdist without enabling it (e.g. `-n auto`) in pytestFlagsArray won't do much.
