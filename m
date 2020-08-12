From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.11.3 -> 0.17.0, move to buildGoModule
Date: Wed, 12 Aug 2020 08:41:31 +0000
Message-ID: <94827.rc469100925@nixpkgs.nixlore.dev>
In-Reply-To: <94827.rc468770859@nixpkgs.nixlore.dev>
References: <94827@nixpkgs.nixlore.dev> <94827.rc468770859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94827#discussion_r469100925
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
> @@ -1,24 +1,23 @@
> [...]
>      repo   = pname;
>      rev    = "v${version}";
> -    sha256 = "035czgr0rn6gcv24vnlr35n9yvy0fwq4spdzsc76gfxckcbcmzz0";
> +    sha256 = "0bd01fmrf17njzf8ri4bw4qi7bxcvd3dx7yyf42qfvnp7hrfzipk";
>    };
> -
> -  goPackagePath = "github.com/windmilleng/tilt";
> +  vendorSha256 = "18iiy5fv2jk07k8lfj6h60ldkm8i2zkhz61pf1ynw30jvh1yk93r";

Ah, I wasn't aware, there's no indication in the docs that it should be used as such [source](https://github.com/nixos/nixpkgs/blob/cbab6729cdaa42d23d6a54832de6c0e4bb67d6ed/pkgs/development/go-modules/generic/default.nix#L21-L22).

However `tilt`'s [Makefile](https://github.com/tilt-dev/tilt/blob/3a50ff29915de426739f9e9fbe859291fc9c3ba2/Makefile) makes use of the vendored dependencies, so we should align (I should have checked that to start with).
