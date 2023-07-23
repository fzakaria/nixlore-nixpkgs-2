From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: enable on aarch64-linux
Date: Sun, 23 Jul 2023 02:33:53 +0000
Message-ID: <235879.rc1271371631@nixpkgs.nixlore.dev>
In-Reply-To: <235879.rc1217063007@nixpkgs.nixlore.dev>
References: <235879@nixpkgs.nixlore.dev> <235879.rc1217063007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235879#discussion_r1271371631
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -243,7 +243,7 @@ stdenv.mkDerivation rec {
>      ];
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ chkno fgaz thekostins ];
> -    platforms = platforms.x86_64;
> +    platforms = if (enableServer && !enableClient) then platforms.linux else platforms.x86_64;

SGTM. Done.
