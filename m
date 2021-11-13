From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: cleanup, take maintainership
Date: Sat, 13 Nov 2021 01:55:39 +0000
Message-ID: <145647.rc748666583@nixpkgs.nixlore.dev>
In-Reply-To: <145647.rc748596746@nixpkgs.nixlore.dev>
References: <145647@nixpkgs.nixlore.dev> <145647.rc748596746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145647#discussion_r748666583
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
> @@ -30,27 +28,27 @@ stdenv.mkDerivation rec {
>      sha256 = "1hmpz6k0mr6salv0nprvm1g0rdjva1kx03bdf1scw8a38d5mspbi";
>    };
>  
> -  configurePhase = ''
> +  preConfigure = ''
>      sed -i Makefile -e 's|^OBJS=|OBJS=$(EXTRA_OBJS) |'

More or less, I saw the `Makefile` and there were no other possible matches.

If this is really important, we should always avoid usage of `substituteInPlace` them.
