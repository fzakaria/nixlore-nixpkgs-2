From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Fri, 26 Jan 2024 05:44:40 +0000
Message-ID: <239384.c1911519415@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1911519415
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've thrown together [a branch](https://github.com/cpick/nixpkgs/tree/fix-wezterm) that contains your above fix and it's working well for me locally. Do you have a thought on what may be a good way to try to get it (or something like it) merged?

The `buildPackages` part in `rustPlatform` is probably wrong, but I don’t know what a good solution is. I reached out on [NixOS contributors](https://matrix.to/#/#dev:nixos.org) channel on Matrix to see if there’s an appropriate team or maintainers who might be able to weigh in.

> Ultimately, it would make sense if the whole reason the wezterm package was bumped to SDK 11.0 is because something it depends on needs it and these piecemeal workarounds aren't going to cut it.

It needs the UserNotifications framework, which requires the 10.14 SDK or newer. aarch64-darwin satisfies that by default, but x86_64-darwin doesn’t.
