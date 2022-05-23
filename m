From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: document fakeNss, binSh
Date: Mon, 23 May 2022 21:34:40 +0000
Message-ID: <174093.rc879884367@nixpkgs.nixlore.dev>
In-Reply-To: <174093.rc879773475@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev> <174093.rc879773475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093#discussion_r879884367
X-GitHub-Login: flokli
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

in the case of `etc/passwd` already being present in another layer, I'd expect the merging (with default priority) to just fail (?).

Shell commands are way less declarative. The code in `examples.nix` before f7ee2706c2aaef359dd05b6910dcbfa6b3493dee, and the `useradd --system --gid nginx nginx` in there wasn't very reproducible - you're not exactly sure what user id `useradd` will pick.
