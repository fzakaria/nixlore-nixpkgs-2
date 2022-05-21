From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Sat, 21 May 2022 14:23:47 +0000
Message-ID: <173671.rc878701083@nixpkgs.nixlore.dev>
In-Reply-To: <173671.patch.b465f1a92f90@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.patch.b465f1a92f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r878701083
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/opentracker/default.nix b/pkgs/tools/games/opentracker/default.nix
> @@ -60,6 +60,6 @@ buildDotnetModule rec {
>      license = licenses.mit;
>      maintainers = [ maintainers.ivar ];
>      mainProgram = "OpenTracker";
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" ];

Shouldn't the platform remain as is and just have `broken = (stdenv.isLinux && (!stdenv.isx86_64));`?
