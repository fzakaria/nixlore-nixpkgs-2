From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: 1.0.0b12 -> 1.0.0
Date: Thu, 01 Oct 2020 04:26:58 +0000
Message-ID: <99213.rc497976754@nixpkgs.nixlore.dev>
In-Reply-To: <99213.patch.abfbca91e70e@nixpkgs.nixlore.dev>
References: <99213@nixpkgs.nixlore.dev> <99213.patch.abfbca91e70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99213#discussion_r497976754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -49,14 +59,23 @@ buildPythonPackage rec {
> [...]
> +    flask
> +    gevent
> +    psutil
> +    pytest
> +    pytest-timeout
> +    pytest_xdist
> +    requests
> +  ] ++ stdenv.lib.optional (!isPy27) [

```suggestion
  ] ++ lib.optional (!isPy27) [
```
