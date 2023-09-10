From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deluge uses outdated libtorrent but the package definition is up-to-date
Date: Sun, 10 Sep 2023 15:07:26 +0000
Message-ID: <254338.c1712838395@nixpkgs.nixlore.dev>
In-Reply-To: <254338@nixpkgs.nixlore.dev>
References: <254338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254338#issuecomment-1712838395
X-GitHub-Login: wietsedv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that explains it! Github search did not show this to me when I searched for it.

Should this override be removed? Upstream Deluge has no constraints so a normal pypi install will use 2.0.x by default (even though 1.2.x is still [supported](https://github.com/deluge-torrent/deluge/blob/develop/DEPENDS.md?plain=1#L44)). Moreover, the test version is [pinned](https://github.com/deluge-torrent/deluge/blob/develop/requirements-tests.txt#L1) to 2.0.x.

EDIT: Deluge libtorrent was pinned to 1.2 in this pr: https://github.com/NixOS/nixpkgs/pull/107194 Supposedly, Deluge 2.0.3 was not entirely compatible with libtorrent 2.0. There is no explicit mention in the Deluge changelog about this, except for a "Remove libtorrent deprecated functions." line in the changelog of Deluge 2.1. And as I mentioned, upstream uses libtorrent 2.0, so the override seems outdated. I have not spotted obvious issues with libtorrent 2.0.9 in Deluge 2.1.1 myself.
