From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedbackd: 0.0.1 -> 0.1.0
Date: Sat, 17 Dec 2022 23:30:04 +0000
Message-ID: <206634.rc1051497267@nixpkgs.nixlore.dev>
In-Reply-To: <206634.patch.7aa0bc3c377d@nixpkgs.nixlore.dev>
References: <206634@nixpkgs.nixlore.dev> <206634.patch.7aa0bc3c377d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206634#discussion_r1051497267
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -28,24 +30,23 @@ let
> [...]
> -  # Not an actual upstream project release,
> -  # only a Debian package release that is tagged in the upstream repo
> -  version = "0.0.1";
> +  version = "0.0.2";
>  
> -  outputs = [ "out" "dev" ]
> -    # remove if cross-compiling gobject-introspection works
> -    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];

If I keep the `devdoc` output, the build fails with:

```
error: builder for '/nix/store/c32184c88f38zr65c5cf4lqsw1dzj4jv-feedbackd-0.0.2.drv' failed to produce output path for output 'devdoc' at '/nix/store/c32184c88f38zr65c5cf4lqsw1dzj4jv-feedbackd-0.0.2.drv.chroot/nix/store/n0hs8jj56yrff48ikhzn6k3hdgag9bib-feedbackd-0.0.2-devdoc'
```
