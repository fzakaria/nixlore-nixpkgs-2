From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Fri, 04 Mar 2022 23:15:57 +0000
Message-ID: <161997.rc819977673@nixpkgs.nixlore.dev>
In-Reply-To: <161997.patch.c4aaa4ce1c6d@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev> <161997.patch.c4aaa4ce1c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#discussion_r819977673
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -163,60 +141,44 @@ in buildFHSUserEnv rec {
>      xorg.libxshmfence
>      xorg.libXxf86vm
>      libelf
> -  ] ++ (if (!nativeOnly) then [
> -    (steamPackages.steam-runtime-wrapped.override {
> -      inherit runtimeOnly;
> -    })
> -  ] else [

Have a closer look at this if expression; everything below this are the *packages for nativeOnly*.

This change makes it so nativeOnly packages are always included. That's not what we want!
