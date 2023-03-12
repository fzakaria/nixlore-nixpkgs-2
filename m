From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] got: 0.83 -> 0.86
Date: Sun, 12 Mar 2023 20:32:11 +0000
Message-ID: <220891.rc1133318238@nixpkgs.nixlore.dev>
In-Reply-To: <220891.patch.c1fa5340ef6f@nixpkgs.nixlore.dev>
References: <220891@nixpkgs.nixlore.dev> <220891.patch.c1fa5340ef6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220891#discussion_r1133318238
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -17,12 +17,18 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace configure --replace 'xdarwin' 'xhomebrew'
>    '';
>  
> +  patches = [ ./darwin.patch ];
> +
> +  preBuild = ''
> +    buildFlagsArray+=(CFLAGS="-DHAVE_STRLCPY=1 -DHAVE_STRLCAT=1 -DHAVE_STRNSTR=1 -DHAVE_STRMODE=1")
> +  '';

Without these buildFlags the buildPhase fails on macOS with conflicting types for strmode.
