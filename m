From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: 20210621 -> 20220208
Date: Tue, 04 Jan 2022 17:40:47 +0000
Message-ID: <153484.rc778269608@nixpkgs.nixlore.dev>
In-Reply-To: <153484.patch.09c4dcb0cef7@nixpkgs.nixlore.dev>
References: <153484@nixpkgs.nixlore.dev> <153484.patch.09c4dcb0cef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153484#discussion_r778269608
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bmake/default.nix b/pkgs/development/tools/build-managers/bmake/default.nix
> @@ -48,15 +46,18 @@ stdenv.mkDerivation rec {
> [...]
> -  # makefile clobbers a distinct, shipped, Makefile and causes
> -  # infinite recursion during tests which eventually fail with
> -  # "fork: Resource temporarily unavailable"
> +  # The generated makefile is a small wrapper for calling ./boot-strap with a
> +  # given op. On a case-insensitive filesystem this generated makefile clobbers
> +  # a distinct, shipped, Makefile and causes infinite recursion during tests
> +  # which eventually fail with "fork: Resource temporarily unavailable"
>    configureFlags = [

I don't think rewrapping comments is a useful change.
