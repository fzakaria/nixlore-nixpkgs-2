From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Wrap an unwrapped derivation
Date: Wed, 16 Dec 2020 08:19:53 +0000
Message-ID: <106959.c745895857@nixpkgs.nixlore.dev>
In-Reply-To: <106959@nixpkgs.nixlore.dev>
References: <106959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106959#issuecomment-745895857
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be more helpful to use "--suffix" instead of "--prefix" so the user can use their own Nix version?

I think it depends on what the maintainer meant when they wrapped it. If it was meant to ensure compatibility, it would defeat the purpose to use `--suffix`, because a user might have a `nix` in their path (which would then be used instead of what in the suffix of the PATH in the wrapper) which might not be compatible.

> The main concern with wrapping in this way is that it makes it much harder to override the Rust "unwrapped" derivation.

I modified the changes so now it is possible to override the unwrapped derivation as well, with examples in the comments of `wrapper.nix`.
