From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen-bubble: add desktop file
Date: Thu, 11 Feb 2021 07:02:48 +0000
Message-ID: <112716.rc574283056@nixpkgs.nixlore.dev>
In-Reply-To: <112716.patch.976ac59e4119@nixpkgs.nixlore.dev>
References: <112716@nixpkgs.nixlore.dev> <112716.patch.976ac59e4119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112716#discussion_r574283056
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/frozen-bubble/default.nix b/pkgs/games/frozen-bubble/default.nix
> @@ -17,6 +28,11 @@ perlPackages.buildPerlModule {
>  
>    perlPreHook = "export LD=$CC";
>  
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/* $out/share/applications/

`install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*`
And then you can drop `mkdir`.
