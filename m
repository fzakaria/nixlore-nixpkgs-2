From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: noto-fonts-emoji significantly slow down derivation build/compile times for OS image building
Date: Fri, 22 Sep 2023 06:14:59 +0000
Message-ID: <256620.c1730858740@nixpkgs.nixlore.dev>
In-Reply-To: <256620@nixpkgs.nixlore.dev>
References: <256620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256620#issuecomment-1730858740
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look into this, and it seems like we're just following the makefile. Your `zopflipng` observation is due to these lines in the source:

https://github.com/googlefonts/noto-emoji/blob/934a5706f1f3dd2605c4d9b5d9162fd7f89d8702/Makefile#L191-L192

If you want to optimize the build process with batch processing etc., I think upstream would be the best place to start.

Although the repository does not create releases using githubs release system, there seems to be some prebuilt versions in https://github.com/googlefonts/noto-emoji/tree/main/fonts, but they don't seem to be kept up to date very well. However, [the AUR package uses these](https://gitlab.archlinux.org/archlinux/packaging/packages/noto-fonts-emoji/-/blob/main/PKGBUILD?ref_type=heads).

It's also a possibility to try downloading it directly from google fonts, but I think we'd need a custom fetcher. The website first sends a request to https://fonts.google.com/download/list?family=Noto%20Color%20Emoji to figure out what the hash/URL for the latest version of the font is.
