From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Wed, 17 Feb 2021 08:15:31 +0000
Message-ID: <113294.c780384699@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294#issuecomment-780384699
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To give some data point for this discussion I tried to split the nodePackages into directories of packages that go together.
> 
>     * Only make a new directory with at least 2 packages
> 
>     * Put things with similar dependencies together
> 
> 
> Looking at git, this adds 110k lines but removes 50k.
> Running a generate.sh in the main directory now takes about 15 min.
> In each of the sub-directories it takes less than a minute.
> 
> How do you feel about this intermediary step of splitting by theme?
> 
>     * I personally it makes it easier to contribute a new packages. Which is ultimately what we want if we want to grow the community.
> 
>     * Potentially updating and maintaining a package becomes much easier.
> 
>     * I definitely think it's not a solution for the long term, but it seems to me that it would make the situation with nodePackages easier for the next year or so, at least until we make a better solution happen.
> 
> 
> Curious to have feedback.
> 
> (of course, I took the mechanical approach of copy pasting generate.sh, it can probably be abstracted into a single script. Many improvements can surely be made. I'm more interested to know if you think this is a viable alternative.)

Could the same not be achieved by having a cache in node2nix without having to commit tons of node expression. I am mainly worried about evaluation memory because it does not look like we will get improvements in this area while nixpkgs grows.
