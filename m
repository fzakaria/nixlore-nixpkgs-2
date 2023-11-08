From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 06:20:02 +0000
Message-ID: <253203.c1801162132@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1801162132
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus Still investigating this bug, but I only have a few hypotheses left that I'm hoping to narrow down:

- In your NixOS `configuration.nix` (or corresponding flake), is `services.gnome.glib-networking.enable = true`? It's a longshot, but I'm just guessing based on the appearance of the error that you may be a GNOME user. I've tested on a fresh NixOS 23.05 GNOME install and not been able to reproduce, but perhaps an older install with configs accumulated over time may behave differently.
- The News/Changelog pages are webviews for [this]([url](https://am2r-community-developers.github.io/DistributionCenter/news.html)) and [this](https://am2r-community-developers.github.io/DistributionCenter/changelog.html) website respectively - are you able to connect and view those pages in a browser?
- What is your OS locale set to (either the `LC_ALL` env var or `i18n.defaultLocale` in the NixOS config)? I think strings in C# are UTF-8, but maybe locales interact with the webview URIs in odd ways.
