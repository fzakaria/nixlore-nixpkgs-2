From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.1.4 -> 2.1.7
Date: Fri, 17 Jun 2022 20:37:37 +0000
Message-ID: <177804.rc900487917@nixpkgs.nixlore.dev>
In-Reply-To: <177804.rc900425045@nixpkgs.nixlore.dev>
References: <177804@nixpkgs.nixlore.dev> <177804.rc900425045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177804#discussion_r900487917
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-iscsi/default.nix b/pkgs/os-specific/linux/open-iscsi/default.nix
> @@ -23,8 +23,17 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      sed -i 's|/usr|/|' Makefile
> +
> +    # Remove blanket -Werror. Fails for minor error on gcc-11.
> +    sed -i 's| -Werror | |g' libopeniscsiusr/Makefile usr/Makefile

Oh, good point! I keep forgetting about it. Changed to `substituteInPlace usr/Makefile --replace ' -Werror ' ' '`
