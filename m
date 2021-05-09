From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Sun, 09 May 2021 16:18:01 +0000
Message-ID: <122286.c835837350@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-835837350
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is not a huge problem either way. In the worst case I just mark them manually broken.
> > But I am not sure what the most principled way forward is. It strikes me as a bit weird anyways that we don‘t have jobs with unknown license but then we take no issue in building them for reverse dependencies?
> 
> To be honest the correct way forward is to patch cabal2nix to emit `lib.licenses.unfree` instead of `unknown`. Unknown literally means that and as well that we can't know if we'll run into legal issues if we build such packages on hydra and redistribute them in binary form.

I think it’s not that easy. I have looked at a few of those packages. (I count 496 with LICENSE unknown.) Unknown means that hackage displays the license as `LicenseRef-OtherLicense`. Which means "custom". All licenses I looked at were open source. Some even CC0.

Also consider this: https://hackage.haskell.org/upload

> The code and other material you upload and distribute via this site must be under an open source license.

So IANAL but I assume we are pretty safe with assuming that all packages on Hackage are somehow Open Source licensed.

I am curious about other opinions but (until I here new arguments) I vote for enabling builds of those packages.

I am totally happy with maintaining a deny-list of packages where we know that we don‘t have the right to distribute them. But since we are processing packages in an automated fashion I can‘t imagine that we will get in a lot of trouble if we assume that it’s not the case.
