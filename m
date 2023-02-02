From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Thu, 02 Feb 2023 20:30:13 +0000
Message-ID: <212086.c1414335261@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1414335261
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the latest commit in Kent's master simply works, why do we double the effort by extracting a diff/patch from it and applying to upstream? If we simply use the developer's git:

1. It works out-of-the-box;
2. We already have to manually bump the commit and kernel major version – we could also manually bump the full version – I could do it, I already manually bump linux-lqx and linux-zen;
3. It's guaranteed to keep working, tested by Kent himself – this issue wouldn't reappear;
4. We wouldn't reinvent the wheel, we already do this for zen-kernels (src is totally replaced by a new fetchFromGitHub)

We would, of course, lose the mirrors to the source (when using evilpiepirate.org), for solving this we could use GitHub that at least have a CDN (rn it is currently correctly mirrored).
