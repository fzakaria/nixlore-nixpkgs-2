From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Make build against libupnp 1.14 ok
Date: Tue, 06 Oct 2020 21:00:15 +0000
Message-ID: <99899.rc500592673@nixpkgs.nixlore.dev>
In-Reply-To: <99899.rc500585377@nixpkgs.nixlore.dev>
References: <99899@nixpkgs.nixlore.dev> <99899.rc500585377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99899#discussion_r500592673
X-GitHub-Login: timokau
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

No, we don't change the version for minor compatibility patches. Some distros include a patch-level in the version, but we don't need that since the full derivation name is unique anyway (with the hash).
