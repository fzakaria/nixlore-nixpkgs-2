From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: Use gitMinimal instead of git to reduce download size
Date: Wed, 18 Jan 2023 15:14:32 +0000
Message-ID: <196991.c1387234831@nixpkgs.nixlore.dev>
In-Reply-To: <196991@nixpkgs.nixlore.dev>
References: <196991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196991#issuecomment-1387234831
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you have a normal git already installed this will actually increase system closure size because then you have both installed.
> 
> You would need to use the same channel for your shell and your system. I am on unstable so from time to time it fetch different version of git. for instance I have 2.37.3 and 2.37.2 each downloading perl + my system git (I am on Darwin)
> 
> > If so we can't change this because then we would be missing git ssh support.
> 
> With this I am able to clone from ssh url. `nix shell -i nixpkgs#gitMinimal nixpkgs#openssh`
> 
> Also I don't understand for which feature perl is pulled in gitMinimal `-i` and `-p` works fine so I think this comment is outdated https://github.com/git/git/blob/45c9f05c44b1cb6bd2d6cb95a22cf5e3d21d5b63/INSTALL#L122-L130

I think it's more common for people to have channels in sync or use nixpkgs-review installed via home-manager/nixos. If you don't like the default, you can still override `nixpkgs-review.override { git = gitMinimal; }`. That's why I am closing this.
