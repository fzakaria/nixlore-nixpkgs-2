From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidsvn: fix the build
Date: Thu, 12 May 2022 09:51:26 +0000
Message-ID: <172540.rc871185134@nixpkgs.nixlore.dev>
In-Reply-To: <172540.rc871158863@nixpkgs.nixlore.dev>
References: <172540@nixpkgs.nixlore.dev> <172540.rc871158863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172540#discussion_r871185134
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rapidsvn/default.nix b/pkgs/applications/version-management/rapidsvn/default.nix
> @@ -18,12 +18,27 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    meta = {
>      description = "Multi-platform GUI front-end for the Subversion revision system";
>      homepage = "http://rapidsvn.tigris.org/";
>      license = lib.licenses.gpl3Plus;
>      maintainers = [ lib.maintainers.viric ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

In general unless we have a strong reason to not do so (like, something that is really designed only to run in Linux + Darwin), it is better to set it to either `platforms.all` (may be too broadly, this includes Windows) or `platforms.unix` (safer-ish because it only allows POSIX systems).

The dependencies itself will be taken care by the dependencies (if any dependency doesn't build in the platform, this will show as the issue of the build failure). This is also good because when someone want to make this package work, in say, FreeBSD for example, they will need to focus in making Subversion work and not this package.
