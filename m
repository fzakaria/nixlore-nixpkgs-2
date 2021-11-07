From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: inherit TERMINFO* env vars also for doas
Date: Sun, 07 Nov 2021 22:09:37 +0000
Message-ID: <136793.c962689270@nixpkgs.nixlore.dev>
In-Reply-To: <136793@nixpkgs.nixlore.dev>
References: <136793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136793#issuecomment-962689270
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using wayland, it should be quite easy; just run `foot` from a `nix-shell` or similar and then try running `doas htop` inside it (or any other application that queries the terminfo database).

This would prove that the `TERMINFO` env var pointing to `foot`'s terminfo db in the nix store would be preserved. Otherwise you can just look at `TERMINFO_DIRS`, it should include at least one directory pertaining to the (outer) user's profile.
