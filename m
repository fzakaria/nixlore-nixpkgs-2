From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Tue, 15 Feb 2022 01:47:13 +0000
Message-ID: <159612.c1039763206@nixpkgs.nixlore.dev>
In-Reply-To: <159612@nixpkgs.nixlore.dev>
References: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1039763206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * pipewire-media-session-0.4.1 → pipewire-0.3.45-dev
> * python3.9-brotlicffi-1.0.9.2 → python3.9-cffi-1.15.0-dev

I tried removing these references but the size changes were insignificant, IIRC.

> speech-dispatcher-0.11.1 pulls in multiple speech systems, including mbrola-3.3 at 677 MB and flite-2.2 at 64 MB; do we need them all?

Presumably, different implementations have different quality for different languages. Mbrola was [specifically requested](https://github.com/NixOS/nixpkgs/pull/93401).

> There are two copies of webkitgtk-2.34.5 with different hashes, at 124 MB each; one of them is used only by yelp-41.2.

This is a consequence of `libsoup-3.0` changing ABI so `webkitgtk-4.0` linked against `libsoup-2.0` cannot be used in packages linked against `libsoup-3.0`. However, most of those (including Yelp) will still build with `webkitgtk-4.0` and `libsoup-2.0` so we could switch to that for now.
