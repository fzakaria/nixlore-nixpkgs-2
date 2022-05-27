From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xkcd-font: fix build
Date: Fri, 27 May 2022 16:47:40 +0000
Message-ID: <174776.rc883781391@nixpkgs.nixlore.dev>
In-Reply-To: <174776.patch.05e4997ae977@nixpkgs.nixlore.dev>
References: <174776@nixpkgs.nixlore.dev> <174776.patch.05e4997ae977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174776#discussion_r883781391
X-GitHub-Login: SuperSandro2000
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

Please add a comment why we want this.
