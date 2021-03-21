From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.dockertools.buildLayeredImage: support custom layer packing strategies
Date: Sun, 21 Mar 2021 17:05:44 +0000
Message-ID: <116446.rc598308789@nixpkgs.nixlore.dev>
In-Reply-To: <116446.patch.4772681c2a80@nixpkgs.nixlore.dev>
References: <116446@nixpkgs.nixlore.dev> <116446.patch.4772681c2a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116446#discussion_r598308789
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/layer-strategies/popularity_weighted_top.py b/pkgs/build-support/docker/layer-strategies/popularity_weighted_top.py
> @@ -0,0 +1,15 @@
> [...]
> +
> +available_layers = int(sys.argv[1])
> +pkgs = [x.strip() for x in sys.stdin.readlines()]
> +
> +# Layers [2, limit] have 1 pkg each, of the user's top-most pkgs,
> +# and layer 1 has the remainder.
> +user_pkgs = pkgs[-(available_layers - 1):]
> +layers = [pkgs[:-(available_layers - 1)]]

Just realized this produces an empty layer when there are less `pkgs` than `available_layers`: `layers = [ [] ]`.

You could check if you have any base layers before initializing `layers`. Here's what I tested locally:
```python
base_pkgs = pkgs[:-(available_layers - 1)]

layers = [base_pkgs] if base_pkgs else []
layers.extend([pkg] for pkg in user_pkgs)
```
