From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: add aarch64-darwin support
Date: Mon, 29 May 2023 08:32:41 +0000
Message-ID: <234732.rc1209071012@nixpkgs.nixlore.dev>
In-Reply-To: <234732.rc1209058660@nixpkgs.nixlore.dev>
References: <234732@nixpkgs.nixlore.dev> <234732.rc1209058660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234732#discussion_r1209071012
X-GitHub-Login: JesusMtnez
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

@wegank `darwin` artifact is going to be the same for both architectures. Is it really necessary to duplicate it? I am open to better ways of doing this, but duplicating seems not the best one. What do you think?
