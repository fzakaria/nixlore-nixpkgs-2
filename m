From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xkcd-font: fix build
Date: Mon, 30 May 2022 03:13:28 +0000
Message-ID: <174776.rc884388927@nixpkgs.nixlore.dev>
In-Reply-To: <174776.patch.05e4997ae977@nixpkgs.nixlore.dev>
References: <174776@nixpkgs.nixlore.dev> <174776.patch.05e4997ae977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174776#discussion_r884388927
X-GitHub-Login: Artturin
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

I came up with a shorter way of doing this https://github.com/NixOS/nixpkgs/pull/175381/files#diff-065071edaa386151863b7c71f585da7d8d1d15f9bd21a65a9f1cbb4ccdcde26aR13
