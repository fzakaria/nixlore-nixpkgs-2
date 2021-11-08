From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing tests on aarch64-linux
Date: Mon, 08 Nov 2021 00:05:29 +0000
Message-ID: <145022.rc744338720@nixpkgs.nixlore.dev>
In-Reply-To: <145022.patch.58524356c4af@nixpkgs.nixlore.dev>
References: <145022@nixpkgs.nixlore.dev> <145022.patch.58524356c4af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145022#discussion_r744338720
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -68,8 +68,8 @@ buildPythonPackage rec {
>    inherit doCheck;
>  
>    preCheck = ''
> -    # Some tests depends on executables on PATH
> -    PATH="$out/bin:${gunicorn}/bin:$PATH"
> +    # Some tests depends on sanic on PATH
> +    PATH="$out/bin:$PATH"

My mistake on the previous PR. Gunicorn is already on `checkInputs` so it should be already available on `PATH`.

It is just sanic itself that isn't.
