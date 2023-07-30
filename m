From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 30 Jul 2023 11:53:08 +0000
Message-ID: <246169.c1657119530@nixpkgs.nixlore.dev>
In-Reply-To: <246169@nixpkgs.nixlore.dev>
References: <246169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246169#issuecomment-1657119530
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Also all-packages.nix should be change to emacs = emacs29;
> 
> > But only on unstable, right?
> 
> Should I change that?
> 
> Then there is no point for pkg.emacs29 (which currently exist on unstable?) Also in that case, new addition as, is also expected:
> 
> `emacs-pgtk = emacs29-pgtk`

The problem is that the version bump should apply to both `unstable` and `release-23.05`.
But if you add these other changes as well, then that's going to break `release-23.05`, since the release should not alter the (major) versions of the packages included.

I would do these changes in a separate PR, pertaining only to `unstable`.

But I'm a NixOS novice, so let's hear also to more experienced people.

Thanks for the PR, BTW!
