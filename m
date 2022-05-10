From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 19:12:28 +0000
Message-ID: <172366.rc869597312@nixpkgs.nixlore.dev>
In-Reply-To: <172366.rc869585357@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.rc869585357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869597312
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -24,7 +24,8 @@ stdenv.mkDerivation rec {
>      libxshmfence
>      mesa
>      nss
> -    (wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })
> +    wrapGAppsHook
> +    makeWrapper

No: https://github.com/NixOS/nixpkgs/blob/519c054c1eb32d5fb68de5375364809a00b3a623/pkgs/applications/networking/instant-messengers/discord/linux.nix#L31

Only one wrapper, the `wrapProgramShell` one (with the arguments from the GApps wrapper).
