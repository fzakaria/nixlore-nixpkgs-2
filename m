From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Puddletag fails to run
Date: Tue, 31 Jan 2023 23:17:05 +0000
Message-ID: <212738.c1411205852@nixpkgs.nixlore.dev>
In-Reply-To: <212738@nixpkgs.nixlore.dev>
References: <212738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212738#issuecomment-1411205852
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there is a substantial difference

My version wraps twice, so the original wrapper and all its settings are still there, in `.puddletag-wrapped`, while the real puddletag script is now in `..puddletag-wrapped-wrapped`.
> and wrapping doesn't seem to work properly without the extra line, even though it should work.

There's a note at the bottom of [the qt section of the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies) which says that `wrapQtAppsHook` doesn't wrap scripts, only ELF binaries. I don't know what the reasoning for that is, but apparently invoking the wrapping manually is "what you're supposed to do". At least as far as I could tell.
