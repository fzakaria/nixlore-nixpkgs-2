From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Sun, 08 May 2022 08:25:33 +0000
Message-ID: <171976.c1120373831@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1120373831
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice investigation :D
> 
>1. Recommend installing another CJK font that isn't variable for these old applications, e.g. Source Han that still uses the TTC

Not feasible long term assuming you're planning to migrate all of them. Also, discord does not seem to be planning to upgrade their electron. (check the submitted date on the [AUR package](https://aur.archlinux.org/packages/discord_arch_electron))
> 
>2. Revert Noto CJK to the TTC version, wait until Discord updates their version of Electron (could take months). Optionally package the variable font as a separate version `noto-fonts-cjk-vf`
> 

This breaks less things for downstream users but will need an alias later on. (downvote)
> 
>3. Package the TTC version of Noto CJK as a separate version `noto-fonts-cjk-ttc`
> 

I think this is my favorite since it kind of hints "this is legacy" but we can keep it around for a while.
