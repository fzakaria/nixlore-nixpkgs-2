From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 26 Mar 2026 16:54:37 +0000
Message-ID: <188086.c4136594194@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-4136594194
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If the primary concern is maintenance burden, I would be happy to submit a PR which implements the 1-line patch solution. Also, would it be feasible to do this with `postPatch`? Something like:
> > ```
> > substituteInPlace chrome/common/chrome_paths.cc --replace "/usr/share/" "/etc/chrome-usr-share/"
> > ```
> 
> Has [libredirect](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libredirect/package.nix) been considered? No build time patching needed.

No, I wasn't aware of it. That is a glorious hack!

I'll check if this works with Chromium when I have time---I'm not sure if they do something too cursed with glibc. For example, preloading an alternative `malloc` implementation breaks Chromium because they interchange `glibc` malloc calls with their own `malloc` implementation.
