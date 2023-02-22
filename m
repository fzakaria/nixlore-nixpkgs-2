From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygments: 2.13.0 -> 2.14.0
Date: Wed, 22 Feb 2023 09:46:57 +0000
Message-ID: <208594.rc1114079044@nixpkgs.nixlore.dev>
In-Reply-To: <208594.patch.a5b66539f03b@nixpkgs.nixlore.dev>
References: <208594@nixpkgs.nixlore.dev> <208594.patch.a5b66539f03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208594#discussion_r1114079044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -49,7 +49,8 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      glibcLocales
> -    hypothesis
> +    # hypothesis indirectly depends on pandas to build its documentation
> +    (hypothesis.override { enableDocumentation = false; })

Not sure if we should move this to python-packages
