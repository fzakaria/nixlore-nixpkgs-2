From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Mon, 18 Jul 2022 07:56:05 +0000
Message-ID: <160554.rc923060262@nixpkgs.nixlore.dev>
In-Reply-To: <160554.rc923029056@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev> <160554.rc923029056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#discussion_r923060262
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

I understand. But isCompatible should return true when it's 64-bit to 32-bit 'normal' linux
