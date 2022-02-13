From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: 0.20.5 -> 0.20.7
Date: Sun, 13 Feb 2022 07:07:50 +0000
Message-ID: <159765.c1037872288@nixpkgs.nixlore.dev>
In-Reply-To: <159765@nixpkgs.nixlore.dev>
References: <159765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159765#issuecomment-1037872288
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@f-f Thought you might be interested in this.

So this r-ryantm account is a bot that watches upstream repositories for new versions.  If it detects a new version, it knows how to automatically update the package in question here in Nixpkgs to the latest version (for `spago`, the bot knows how to run the script `pkgs/development/tools/purescript/spago/update.sh` to update `spago`).

Then all the maintainers (for `spago`, mainly me?) have to do is just a few manual tests and merge in.  The bot makes it slightly easier to keep this package up to date than having to manually run `pkgs/development/tools/purescript/spago/update.sh` and open a PR.

---------------------------------------------

I've tested this by running `sudo nix-build -A spago.passthru.tests --option sandbox relaxed` and it appears that `spago` is working.
