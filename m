From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: add aarch64-darwin support
Date: Mon, 29 May 2023 08:35:00 +0000
Message-ID: <234732.rc1209073424@nixpkgs.nixlore.dev>
In-Reply-To: <234732.rc1209058660@nixpkgs.nixlore.dev>
References: <234732@nixpkgs.nixlore.dev> <234732.rc1209058660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234732#discussion_r1209073424
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
> @@ -8,17 +8,11 @@ let
>    inherit (stdenv.hostPlatform) system;
>    throwSystem = throw "Unsupported system: ${system}";
>  
> -  suffix = {
> -    x86_64-linux = "AppImage";
> -    x86_64-darwin = "dmg";
> -  }.${system} or throwSystem;
> +  suffix = if stdenv.isDarwin then "dmg" else "AppImage";

You can do something like this with `suffix = rec {`:

https://github.com/NixOS/nixpkgs/blob/6e9531b9131da0c6542119f8d700e76d9c2eb1f4/pkgs/tools/networking/ookla-speedtest/default.nix#L28
