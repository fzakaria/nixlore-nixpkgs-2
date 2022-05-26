From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsverity-utils: init at 1.5
Date: Thu, 26 May 2022 07:09:07 +0000
Message-ID: <154572.rc882381770@nixpkgs.nixlore.dev>
In-Reply-To: <154572.rc880790442@nixpkgs.nixlore.dev>
References: <154572@nixpkgs.nixlore.dev> <154572.rc880790442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154572#discussion_r882381770
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fsverity-utils/default.nix b/pkgs/os-specific/linux/fsverity-utils/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, lib
> +, fetchgit
> +, openssl
> +, enableShared ? !stdenv.hostPlatform.isStatic
> +, enableManpages ? false

That would be nice but this is a small override to maintain that makes it a lot easier to avoid it.

I've been building packages from scratch quite a bit with some of my experiments & some cross compiling etc and I think if a program can be built in 2 seconds without a couple manpages or 3 minutes+ with I'm happy to offer that override.

Again, the caching would be nice too.

But again I'm happy to leave it default on
