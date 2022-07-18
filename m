From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Mon, 18 Jul 2022 07:22:11 +0000
Message-ID: <160554.rc923035272@nixpkgs.nixlore.dev>
In-Reply-To: <160554.rc923029056@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev> <160554.rc923029056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#discussion_r923035272
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -36,6 +36,7 @@ rec {
>        config = parse.tripleFromSystem final.parsed;
>        # Determine whether we can execute binaries built for the provided platform.
>        canExecute = platform:
> +        final.isAndroid == platform.isAndroid &&

This is about android bionic libc binary trying to be executed on GNU/Linux host, you can't do that without having android linker and bionic libc on host. Thus without this, compiling stuff to i686 android fails when it tries to do checks..
