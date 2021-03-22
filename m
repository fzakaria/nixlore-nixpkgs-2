From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.dockertools.buildLayeredImage: support custom layer packing strategies
Date: Mon, 22 Mar 2021 10:20:42 +0000
Message-ID: <116446.rc598588033@nixpkgs.nixlore.dev>
In-Reply-To: <116446.rc598308789@nixpkgs.nixlore.dev>
References: <116446@nixpkgs.nixlore.dev> <116446.rc598308789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116446#discussion_r598588033
X-GitHub-Login: roberth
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

We should have a regression test for this.
