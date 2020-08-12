From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.11.3 -> 0.17.0, move to buildGoModule
Date: Wed, 12 Aug 2020 08:18:08 +0000
Message-ID: <94827.rc469086530@nixpkgs.nixlore.dev>
In-Reply-To: <94827.rc468770859@nixpkgs.nixlore.dev>
References: <94827@nixpkgs.nixlore.dev> <94827.rc468770859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94827#discussion_r469086530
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

@zowoq, either will work, the difference is where dependencies are sourced from. When `vendorSha256 = null` the vendor folder supplied with the source is used, as opposed to `deletedVendor = true`  where dependencies will be fetched via `go.mod`.
