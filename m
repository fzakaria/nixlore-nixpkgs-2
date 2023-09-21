From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.checksumdir: init at 1.2.0
Date: Thu, 21 Sep 2023 03:42:44 +0000
Message-ID: <255497.rc1332404727@nixpkgs.nixlore.dev>
In-Reply-To: <255497.patch.df76aa755138@nixpkgs.nixlore.dev>
References: <255497@nixpkgs.nixlore.dev> <255497.patch.df76aa755138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255497#discussion_r1332404727
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "to-mc";
> +    repo = "checksumdir";
> +    rev = version;
> +    hash = "sha256-PO8sRGFQ1Dt/UYJuFH6Y3EaQVaS+4DJlOQtvF8ZmBWQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core

```suggestion
```
I found that we don't need `poetry-core` because there is no build-system entry in the upstream pyproject.toml.
This means it falls back to the `setuptools` build method without using `poetry-core`.
