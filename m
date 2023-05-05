From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package npm separately, or allow override in nodejs packages
Date: Fri, 05 May 2023 22:07:51 +0000
Message-ID: <129632.c1536836035@nixpkgs.nixlore.dev>
In-Reply-To: <129632@nixpkgs.nixlore.dev>
References: <129632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129632#issuecomment-1536836035
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly, this unfortunate combination of nodejs/npm versions is still sometimes a requirement, especially in large or agency projects that got tripped up by the `npm@7` lockfile schema changes and decided to stay on `npm@6` despite it being a terrible downgrade.

One prominent example:

https://github.com/WordPress/gutenberg/blob/0c894c2843bba9cf0b47e18b7c136444e9616172/package.json#L18-L19

Although I prefer to use Nix for this kind of thing, it still seems that mixing and matching Node/npm versions is still either unsupported(?) or its method of attainment still obscure (nothing popped out at me in the manual).
