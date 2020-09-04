From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Fri, 04 Sep 2020 16:30:22 +0000
Message-ID: <89674.rc483731072@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc481163710@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc481163710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r483731072
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -76,6 +77,13 @@ _EOF
>  
>      patchShebangs scripts
>  
> +    # On Darwin, use the Nix-provided libxml2 instead of the patched version

If you look at [the file that’s being patched](https://github.com/HandBrake/HandBrake/blob/master/libhb/module.defs#L48-L64) you see that the patch labeled as Darwin here only applies to Darwin, Cygwin, and MinGW, and since Nix only supports Darwin out of those three, the patch only applies to Darwin. Similarly, the patch labeled as being for Linux is only applied on systems that are not FreeBSD, NetBSD, Darwin, Cygwin, or MinGW, which I believe means that it will only be applied under Linux.

With that being said, though, I agree that this is not really clear just from reading the derivation file. Since it could get messed up in the future if the upstream changes how things work on different platforms, it would be best to change the derivation so that it only makes certain patches when building for certain OSes.

After the discussion in HandBrake/HandBrake#3048, though, I think we should be using the HandBrake-patched versions of libxml2. The HandBrake developers do make an effort to push their changes upstream, and while we can debate whether shipping vendored dependencies is a good idea, I think it’s definitely not a good idea to swap one of HandBrake’s dependencies for a different version and then expect HandBrake to continue to work correctly. When I have some time I’ll look into getting the HandBrake derivation to use the HandBrake-patched version of libxml2.
