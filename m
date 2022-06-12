From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dalle-mini: init at 0.1.0
Date: Sun, 12 Jun 2022 16:51:34 +0000
Message-ID: <177315.rc895206298@nixpkgs.nixlore.dev>
In-Reply-To: <177315.rc895205331@nixpkgs.nixlore.dev>
References: <177315@nixpkgs.nixlore.dev> <177315.rc895205331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177315#discussion_r895206298
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dalle-mini/default.nix b/pkgs/development/python-modules/dalle-mini/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  format = "setuptools";
> +
> +  propagatedBuildInputs = [
> +    einops
> +    emoji
> +    flax
> +    ftfy
> +    jaxlib

Hmm, setup only requires jax but anything using flax needs to use jaxlib for optax:

```
INFO: pip is looking at multiple versions of dalle-mini to determine which version is compatible with other requirements. This could take a while.
ERROR: Could not find a version that satisfies the requirement jaxlib>=0.1.37 (from optax) (from versions: none)
ERROR: No matching distribution found for jaxlib>=0.1.37
```

So I guess I'll specify both?
