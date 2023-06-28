From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R2modman cant launch steam games
Date: Wed, 28 Jun 2023 20:31:35 +0000
Message-ID: <240369.c1612064440@nixpkgs.nixlore.dev>
In-Reply-To: <240369@nixpkgs.nixlore.dev>
References: <240369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240369#issuecomment-1612064440
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue, and I am still unsure of the best way to solve it.  On NixOS, if you want to launch a Steam game from outside the Steam launcher, you would have to run it via `steam-run`.  I chose not to wrap r2modman in the Steam FHS environment, because it can be used with non-Steam games, but doing so may be the most reliable way to let it run non-Steam games as well.

The way I have been using r2modman is only to install mods, then modify the launch command for the game in Steam to run the game through the r2modman profile for said game.

@huantianad Do you think we should wrap r2modman in an FHS environment like we do for Lutris and Heroic?
