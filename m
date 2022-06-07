From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Tue, 07 Jun 2022 16:37:36 +0000
Message-ID: <176152.c1148908913@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1148908913
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I don't think this is a good fix for #176128, because clang might try to produce a far binary for _both_ arches instead.

I find this surprising if true, got any links to documentation? So far everything I've seen to generate fat binaries or bundles is very much opt in with either clang args (clang offload bundler) or different tools (lipo, but I think this is osx only)

> What you want is logic in cc-wrapper itself to only add a `-target ...` if the user didn't already pass one themselves.

Setting aside the fat binaries, I think this makes sense anyway so will look into updating `cc-wrapper`.
