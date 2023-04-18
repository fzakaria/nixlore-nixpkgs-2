From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Tue, 18 Apr 2023 22:24:46 +0000
Message-ID: <218143.c1513863181@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1513863181
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to have broken `ibus` emoji entry, bisect points to `8e5ee715d12efa8fe3d1071d83c141a6a03d328a`. at this commit ibus can no longer properly enumerate and display emoji, giving only a selection of `Favourites` and arbitrary unicode choice (which itself only lists `U+FFFFFFFF` three times). ancestor commit works fine. reverting isn't feasible since more updates have happened since, and other packages require the newer glib version.
