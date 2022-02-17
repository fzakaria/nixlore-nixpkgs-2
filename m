From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 11:53:08 +0000
Message-ID: <157056.c1042870546@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1042870546
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your point. I don't think that's the only thing overlays are for, though: they allow fixing broken packages (or in this case broken lib attributes), and they make everything available under a single namespace.

For nixpkgs, only the first thing applies since nixpkgs expressions won't be using our extensions, so I understand if you don't want to add a `lib` parameter just to be able to fix a broken `lib`.

For NixOS modules though, the second thing also applies, and I think this justifies the last commit, so I will split it into a separate PR (along with the first one which is orthogonal). EDIT: https://github.com/NixOS/nixpkgs/pull/160459
