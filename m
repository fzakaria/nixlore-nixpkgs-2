From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xkcd-font: fix build
Date: Fri, 27 May 2022 18:44:52 +0000
Message-ID: <174776.rc883898777@nixpkgs.nixlore.dev>
In-Reply-To: <174776.rc883781391@nixpkgs.nixlore.dev>
References: <174776@nixpkgs.nixlore.dev> <174776.rc883781391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174776#discussion_r883898777
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/xkcd-font/default.nix b/pkgs/data/fonts/xkcd-font/default.nix
> @@ -11,11 +11,20 @@ in fetchFromGitHub {
> [...]
>      install -Dm444 -t $out/share/fonts/opentype/ xkcd/build/xkcd.otf
>      install -Dm444 -t $out/share/fonts/truetype/ xkcd-script/font/xkcd-script.ttf
> +    for f in * .*; do
> +      case "$f" in
> +        share|.|..) ;;
> +        *) rm -rf "$f" ;;
> +      esac
> +    done

Done :-)
