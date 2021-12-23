From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.openai: init at 0.11.4
Date: Thu, 23 Dec 2021 12:22:32 +0000
Message-ID: <147185.rc774535205@nixpkgs.nixlore.dev>
In-Reply-To: <147185.rc770466904@nixpkgs.nixlore.dev>
References: <147185@nixpkgs.nixlore.dev> <147185.rc770466904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147185#discussion_r774535205
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "O2O4+GkyMyAxJqMNgiyPKoSXeJk0HGAst02QV6c9mJs=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    openpyxl
> +    pandas
> +    pandas-stubs

This is a great question. As far as I understand, mostly from this [comment](https://github.com/openai/openai-python/blob/26fbacb7ff699ed35997010edde3c0aee6599e5b/setup.py#L20) this package is only used with `mypy` to provide type hints. I confess I don’t know much about `mypy` or Python development using Nix, so I’m not sure if this should be a runtime dependency or not.
