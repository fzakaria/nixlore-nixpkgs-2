From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Mon, 16 May 2022 17:57:57 +0000
Message-ID: <173141.rc874009169@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.55c1e633aa3e@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.55c1e633aa3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r874009169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vaa/default.nix b/pkgs/development/python-modules/vaa/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "life4";
> +    repo = pname;
> +    rev = "refs/tags/v.${version}";
> +    hash = "sha256-24GTTJSZ55ejyHoWP1/S3DLTKvOolAJr9UhWoOm84CU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    flit

We should patch `pyproject.toml` to use
```
[build-system]
requires = ["flit_core"]
build-backend = "flit_core.buildapi"
```
