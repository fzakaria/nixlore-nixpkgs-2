From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix eval with aarch64-, but not x86_64-darwin supported
Date: Wed, 12 Jan 2022 08:34:23 +0000
Message-ID: <154506.c1010773747@nixpkgs.nixlore.dev>
In-Reply-To: <154506@nixpkgs.nixlore.dev>
References: <154506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154506#issuecomment-1010773747
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's intentional for there not to be an aarch64 counterpart for things like `darwin-tested` right?

I think it wasn't properly considered how evaluating `release.nix` with just `aarch64-darwin` should work, since that would currently infer `supportDarwin = false`. In any case this change is just to prevent eval failing, not to improve the expression powering the aarch64-darwin channel.
