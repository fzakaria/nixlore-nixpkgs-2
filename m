From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BeatSaberModManager: wrap with xdg-utils
Date: Mon, 29 May 2023 08:27:07 +0000
Message-ID: <234637.rc1209063215@nixpkgs.nixlore.dev>
In-Reply-To: <234637.rc1209040549@nixpkgs.nixlore.dev>
References: <234637@nixpkgs.nixlore.dev> <234637.rc1209040549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234637#discussion_r1209063215
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
> @@ -47,6 +49,11 @@ buildDotnetModule rec {
>      fontconfig
>    ];
>  
> +  # Required for OneClick
> +  makeWrapperArgs = [
> +    ''--prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"''

By prefixing or suffixing the path we know that xdg-open will be available, but in either case we can't be sure that it works or not, because that depends on the runtime configuration. There is no guarantee what the behavior of xdg-open is or if there is an appropriate handle available at runtime.

https://github.com/NixOS/nixpkgs/pull/181171
https://discourse.nixos.org/t/should-we-support-encoding-runtime-dependencies-without-requiring-a-specific-implementation/21031/5
