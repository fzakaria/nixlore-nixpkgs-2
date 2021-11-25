From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Channels advancing ahead of cache availability
Date: Thu, 25 Nov 2021 02:22:41 +0000
Message-ID: <147320.c978749764@nixpkgs.nixlore.dev>
In-Reply-To: <147320@nixpkgs.nixlore.dev>
References: <147320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147320#issuecomment-978749764
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the packages in question part of the `tested` job?

If not, then they are not required for the channel to advance, and may not be built (even if they *are buildable*) when the channel tag is advanced - this usually only happens when builds are cancelled or if a prerequisite build ends up scheduled on a bad machine that errors out during the build somehow.

(This probably does mean that more things that we consider essential should be part of this jobset, though...)

But otherwise: no, the cache should be populated as soon as things are built, independently of the tag being advanced. Even builds which never make it into a version of nixpkgs pushed to one of the "tag branches" make it into the cache, I believe.
