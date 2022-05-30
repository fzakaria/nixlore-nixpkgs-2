From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xkcd-font: fix build
Date: Mon, 30 May 2022 11:49:11 +0000
Message-ID: <174776.rc884743834@nixpkgs.nixlore.dev>
In-Reply-To: <174776.rc884388927@nixpkgs.nixlore.dev>
References: <174776@nixpkgs.nixlore.dev> <174776.rc884388927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174776#discussion_r884743834
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/xkcd-font/default.nix b/pkgs/data/fonts/xkcd-font/default.nix
> @@ -11,11 +11,22 @@ in fetchFromGitHub {
> [...]
>    postFetch = ''
> -    tar xf $downloadedFile --strip=1
> +    pushd $out
> +
>      install -Dm444 -t $out/share/fonts/opentype/ xkcd/build/xkcd.otf
>      install -Dm444 -t $out/share/fonts/truetype/ xkcd-script/font/xkcd-script.ttf
> +
> +    # remove unrelated files

@Artturin If you don't mind, could you include it in your PR?
