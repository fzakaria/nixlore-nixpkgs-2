From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 18:57:21 +0000
Message-ID: <172366.rc869585357@nixpkgs.nixlore.dev>
In-Reply-To: <172366.patch.3c77d361b5e8@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.patch.3c77d361b5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869585357
X-GitHub-Login: thiagokokada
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

So, just to be clear. This will generate two wrappers right? The first one will be the binary one from `wrapGAppsHook` and the second one will be the `wrapProgramShell` call.

Is this correct 🤔 ?
