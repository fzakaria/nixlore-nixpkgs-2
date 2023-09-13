From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Wed, 13 Sep 2023 17:02:50 +0000
Message-ID: <242480.c1718000505@nixpkgs.nixlore.dev>
In-Reply-To: <242480@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#issuecomment-1718000505
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TheBrainScrambler The game staying black is likely because of the symlinks. I had the same issue when using `buildEnv`. The symlink issue is baked into Angelscript, the scripting language the game uses for modding. For security, it does not allow accessing files outside particular directories. The game itself is implemented as a mod, so if those files are behind symlinks, the Angelscript engine will refuse to load the game.

Ah ok, I didn't understand why "The game cannot access files outside the working directory" so it might be worth explaining this in the comments. It should hopefully avoid that someone else makes the mistake that I did and tries to redo this package using symlinks.

> As for the formatting differences, my files were formatted with [Alejandra](https://github.com/kamadorueda/alejandra). I have no personal preference, but I am inclined to trust the experts who developed the Alejandra style-guide. I prefer to keep it unless there is a good reason not to.

Interesting. I'm not really experienced in nixpkgs so I won't fight the style, I was only suggesting that overall style I saw in most packages. I will let the merger decide if it should pass or if there will be a fight.

Did a review of your changes below.
