From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf-twemoji: init at 14.0.2
Date: Thu, 30 Mar 2023 01:48:15 +0000
Message-ID: <211477.c1489568694@nixpkgs.nixlore.dev>
In-Reply-To: <211477@nixpkgs.nixlore.dev>
References: <211477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211477#issuecomment-1489568694
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't taken a close look at the package derivation, but they're probably the same thing. I didn't even know that existed because it [doesn't come up in a nixpkgs search for "twemoji,"](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=twemoji) only [twemoji-color-font](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/data/fonts/twemoji-color-font/default.nix#L25) does. The reason I originally started trying to package ttf-twemoji was because twemoji-color-font has some compatibility issues, in particular in my case with the kitty terminal emulator:

> A color and B&W emoji SVGinOT font built from the Twitter Emoji for Everyone artwork with support for ZWJ, skin tone diversity and country flags.
> 
> The font works in all operating systems, but will currently only show color emoji in Firefox, Thunderbird, Photoshop CC 2017, and Windows Edge V38.14393+. This is not a limitation of the font, but of the operating systems and applications. Regular B&W outline emoji are included for backwards/fallback compatibility.

I'll test my twitter-color-emoji on my system and see if it behaves like my packaging of ttf-twemoji, and if so, I'll close the PR.

Thanks for bringing this up! I really wish package search would have come up with twitter-color-emoji, because that would have saved me many hours trying to figure out Fedora's packaging. I'll open a PR adding Twemoji to the description to help with package search.
