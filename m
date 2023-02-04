From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Sat, 04 Feb 2023 16:42:20 +0000
Message-ID: <210902.rc1096558296@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1096558296
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tvbrowser/default.nix b/pkgs/applications/misc/tvbrowser/default.nix
> @@ -60,7 +47,10 @@ stdenv.mkDerivation rec {
>      rm $out/share/${pname}/${pname}.sh
>  
>      mkdir -p $out/share/applications
> -    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +    mv -t $out/share/{applications,${pname}/${pname}.desktop}

Be more explicit, it will not hurt to unroll this bashism.
