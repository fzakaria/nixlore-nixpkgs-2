From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin broken on nixos-unstable
Date: Thu, 15 Sep 2022 14:01:33 +0000
Message-ID: <191063.c1248144957@nixpkgs.nixlore.dev>
In-Reply-To: <191063@nixpkgs.nixlore.dev>
References: <191063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191063#issuecomment-1248144957
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You attempt to build a very old version 11.0.13. The version in both unstable and stable is 11.5.2. Maybe you did not update your `unstable` channel?

11.0.13 is too old and removed from the normal download directories. It seems torproject only keeps an older, the current, and the next alpha release there, see https://dist.torproject.org/torbrowser/

The full list of old archives can be found here: https://archive.torproject.org/tor-package-archive/torbrowser/. Maybe we should add it as last (fourth) mirror, just in case someone tries to build TBB from an old nixpkgs commit.
