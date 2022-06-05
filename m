From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Sun, 05 Jun 2022 15:50:21 +0000
Message-ID: <174266.c1146837448@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1146837448
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Sorry it's taken me a little while.

For non-static builds, it's very common in Nixpkgs to build both the static and dynamic versions of libraries.  Currently, this patch would disable the static library for normal builds.  I think maybe it would be better to just disable the shared library if we can't build it, and always build the static one.

I think it would also be better to have a more intentional way of controlling this than looking in the CFLAGS — maybe a DISABLE_SHARED environment variable?  Then in Nix we could just set `DISABLE_SHARED = stdenv.hostPlatform.isStatic`.  My instinct is that doing it that way would give us a better chance at getting the patch upstream.

Speaking of which, has there been any upstream discussion of this?  It would be good to submit this patch upstream if not — but as long as it's been offered we probably don't need to wait for upstream to respond before fixing this is Nixpkgs.
