From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: document fakeNss, binSh
Date: Mon, 23 May 2022 18:47:22 +0000
Message-ID: <174093.rc879773475@nixpkgs.nixlore.dev>
In-Reply-To: <174093.patch.6e254a6c353b@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev> <174093.patch.6e254a6c353b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093#discussion_r879773475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,31 @@ buildImage {
> [...]
>  
>  Creating base files like `/etc/passwd` or `/etc/login.defs` is necessary for shadow-utils to manipulate users and groups.
> +
> +## fakeNss {#ssec-pkgs-dockerTools-fakeNss}
> +
> +If your primary goal is providing a basic skeleton for user lookups to work,
> +and/or a lesser privileged user, adding `pkgs.fakeNss` to
> +`build*Image.contents` might be the better choice than a custom script running

I'm not convinced that it's better. The supposedly declarative merging of `contents` is a significant source of uncertainty with `dockerTools`. In fact, merging directories and files is non-trivial, so we ought to provide a well-specified and well-documented method for doing so. Shell commands provide that, even if it's hard to admit that `contents` was a failed design.
