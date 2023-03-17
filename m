From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 15:18:38 +0000
Message-ID: <221229.rc1140370641@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1139832185@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1139832185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140370641
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,372 @@
> [...]
> +    preBuild = ''
> +      mkdir -p out/rslib/i18n/
> +      echo ${builtins.substring 0 8 rev} > out/buildhash
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/lib
> +      mv target/x86_64-unknown-linux-gnu/release/librsbridge.so $out/lib

Fixed by following @oxalica's suggestion I believe. I think the build system we're now leaning on to put that in place handles this right, and if not it's an upstream problem now :upside_down_face:
