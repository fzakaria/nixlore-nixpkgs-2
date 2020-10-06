From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Make build against libupnp 1.14 ok
Date: Tue, 06 Oct 2020 20:46:38 +0000
Message-ID: <99899.rc500585377@nixpkgs.nixlore.dev>
In-Reply-To: <99899.patch.98e5369bafac@nixpkgs.nixlore.dev>
References: <99899@nixpkgs.nixlore.dev> <99899.patch.98e5369bafac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99899#discussion_r500585377
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
> @@ -19,6 +19,14 @@ in
> [...]
>  
> +    patches = [
> +      (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/hzeller/gmrender-resurrect/pull/214.patch";
> +        sha256 = "0fqi58viaq9jg5h5j1725qrach4c3wmfmh0q43q4r8az2pn7dszw";
> +        name = "libupnp.patch";
> +      })
> +    ];

@timokau Given that I patched the build but did not touch the version here, what should I do in regards to the package version? Does that become an unstable version nonetheless?
