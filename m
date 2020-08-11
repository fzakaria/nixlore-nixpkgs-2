From: "w4" <w4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.11.3 -> 0.17.0, move to buildGoModule
Date: Tue, 11 Aug 2020 20:45:12 +0000
Message-ID: <94827.rc468854065@nixpkgs.nixlore.dev>
In-Reply-To: <94827.rc468770859@nixpkgs.nixlore.dev>
References: <94827@nixpkgs.nixlore.dev> <94827.rc468770859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94827#discussion_r468854065
X-GitHub-Login: w4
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

Was hoping this would work fine on other machines! It seems `deleteVendor` is only needed when building the first time after moving from `buildGoPackage`. It's not the most ergonomic since it pulls the dependencies every build, hopefully the cache speeds this up though.

`nixpkgs-review pr 94827` seems to work for me after adding `deleteVendor = true`, how's it looking on your machine?
