From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.20.1
Date: Mon, 02 Oct 2023 06:43:01 +0000
Message-ID: <257093.rc1342325225@nixpkgs.nixlore.dev>
In-Reply-To: <257093.patch.486846dbef5b@nixpkgs.nixlore.dev>
References: <257093@nixpkgs.nixlore.dev> <257093.patch.486846dbef5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257093#discussion_r1342325225
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    dask
> +    distributed
> +    stumpy
> +    cloudpickle
> +  ] ++ dask.optional-dependencies.dataframe;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook

```suggestion
  nativeCheckInputs = [
    pytest-xdist
    pytestCheckHook
```
We can enable parallel testing.
https://github.com/blue-yonder/tsfresh/blob/v0.20.1/setup.cfg#L72
