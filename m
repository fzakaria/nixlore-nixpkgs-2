From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongosh package uses wrong node version v14.20.0 but needs >= 16.15.0
Date: Fri, 19 Aug 2022 08:48:59 +0000
Message-ID: <187337.c1220419945@nixpkgs.nixlore.dev>
In-Reply-To: <187337@nixpkgs.nixlore.dev>
References: <187337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187337#issuecomment-1220419945
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ParetoOptimalDev, thanks for the report!

Indeed, MongoDB things are a little bit complicated at Nix, mostly because of license and packaging issues, I was trying to fix it just to not leave it at a broken state at nixpkgs, but time is a complicated investment.

If you are in a hurry, I suggest that you use mongodb-compass, the expression is not perfect (I still need to find time to fix some  crash issues) but it does have an embedded mongosh that you can use.  The other alternative is to use a container linked to your host network to access your db.

For mongosh specifically, I do not have knowledge about node packages too, but a few experiments here and there, and I get the same results that you related, I think it is best to ping @aaronjheng as the package maintainer, maybe he can help us.
