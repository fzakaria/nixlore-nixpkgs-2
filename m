From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] got: 0.83 -> 0.86
Date: Mon, 13 Mar 2023 06:36:15 +0000
Message-ID: <220891.rc1133490328@nixpkgs.nixlore.dev>
In-Reply-To: <220891.rc1133317878@nixpkgs.nixlore.dev>
References: <220891@nixpkgs.nixlore.dev> <220891.rc1133317878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220891#discussion_r1133490328
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -17,12 +17,18 @@ stdenv.mkDerivation rec {
> [...]
> -    # The configure script assumes dependencies on Darwin are install via
> +    # The configure script assumes dependencies on Darwin are installed via
>      # Homebrew or MacPorts and hardcodes assumptions about the paths of
>      # dependencies which fails the nixpkgs configurePhase.
>      substituteInPlace configure --replace 'xdarwin' 'xhomebrew'
>    '';
>  
> +  patches = [ ./darwin.patch ];

Probably should use an `if` here, instead of lib.optional. It's now broken on Darwin :/
