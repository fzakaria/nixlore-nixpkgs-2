From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Thu, 24 Aug 2023 22:13:15 +0000
Message-ID: <246244.c1692482992@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1692482992
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that musl does not implement `_FORTIFY_SOURCE` and you need to get the functions from a separate library. Though I don't know why that'd only be a problem with `fortify3`; maybe we have some logic to disable fortification on musl that this is overriding, or maybe musl added the fortify stuff but isn't up to date?
