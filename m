From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Mon, 18 Jul 2022 07:20:22 +0000
Message-ID: <160554.rc923034084@nixpkgs.nixlore.dev>
In-Reply-To: <160554.rc923029056@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev> <160554.rc923029056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#discussion_r923034084
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -36,6 +36,7 @@ rec {
>        config = parse.tripleFromSystem final.parsed;
>        # Determine whether we can execute binaries built for the provided platform.
>        canExecute = platform:
> +        final.isAndroid == platform.isAndroid &&

Musl and glibc can both be executed on the same machine.

What if this is about linux.musl vs linux.glibc? Then this would evaluate to false, right? It should evaluate to true in that case, that's my main point.
