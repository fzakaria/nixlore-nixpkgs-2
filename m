From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lensfun can't update lens database
Date: Wed, 30 Dec 2020 23:58:27 +0000
Message-ID: <99009.c752794803@nixpkgs.nixlore.dev>
In-Reply-To: <99009@nixpkgs.nixlore.dev>
References: <99009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99009#issuecomment-752794803
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at the script - it apparently expects stuff to be in `/usr/{local/}share/lensfun` - which won't work on NixOS.

Also, both "update servers" (`http://lensfun.sourceforge.net/db/` and `http://wilson.bronger.org/lensfun-db/`) seem to be offline, and https://lensfun.github.io/ has a blog post from early 2019 searching for new maintainers.

There seem to be some updates in their git repo - instead of trying to hack the updater into some working state, we should probably just *not* ship the lensfun updater scripts at all, and replace `$out/share/lensfun/version_2` should contain a more recent snapshot of the database - either by doing this in nixpkgs, from a snapshot, or by helping out upstream with a new release ;-)
