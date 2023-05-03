From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Wed, 03 May 2023 11:30:42 +0000
Message-ID: <229639.c1532868695@nixpkgs.nixlore.dev>
In-Reply-To: <229639@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#issuecomment-1532868695
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it would also be checking for [`allowAliases`](https://nixos.org/manual/nixpkgs/stable/#opt-allowAliases) to be enabled, and throwing an error only if it was not set. But I don't really know if that's common practice.

It gets an eval error if it's not set and throws if it is set (which eventually aliases are supposed to get converted to throws in general). But since this is a package set and the package moved outside of the set, the current precedent is just immediately throw judging by the python aliases set

We could make it so that you could alias to `pkgs.whatever` (as I mentioned), but it would break that precedent. I don't mind that much either way, but would rather a wider consensus be had before breaking precedent
