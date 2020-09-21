From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: support --force-device-scale-factor for high-DPI displays
Date: Mon, 21 Sep 2020 10:42:17 +0000
Message-ID: <98350.c696036198@nixpkgs.nixlore.dev>
In-Reply-To: <98350@nixpkgs.nixlore.dev>
References: <98350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98350#issuecomment-696036198
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be fine with adding such an option to a wrapper, *however* I'd advise against doing this in `default.nix` since this has the downside that you now have to rebuild the entire package just to change a value which isn't relevant at build-time.

Although rebuilding `spotify` isn't much of an effort, this is actually an anti-pattern IMHO.

A better solution would be to create a wrapper with `symlinkJoin` where you do this in a `postBuild`. Examples for this are e.g. [`rofi`](https://github.com/NixOS/nixpkgs/blob/4fe81e34c96d492721012b735be2e4e6c2c389a4/pkgs/applications/misc/rofi/wrapper.nix) or [`rxvt-unicode`](https://github.com/NixOS/nixpkgs/blob/565724c77596a04e1959af764fe2da91978eaa5c/pkgs/applications/misc/rxvt-unicode/wrapper.nix).

If you need further assistance with this, feel free to ask :)
