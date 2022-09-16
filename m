From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Fri, 16 Sep 2022 13:23:55 +0000
Message-ID: <155655.c1249361492@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1249361492
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think that this idea seems most practical. Also, there is a bit of urgency on this topic in general. The latent caching bugs (like faulty cached NXDOMAIN for lookups that _once_ lost a UDP packet) keep creeping up every now and then and there's little we can do (except restart nscd if it happens and disable nscd if the affected node doesn't use any of the modules).

However, I wish @edolstra's statement about the caching was true. We do set it to 0 but there are significant caching bugs in nscd that _still_ trigger even when turned off ... 😢 

> > What if we kept nscd, but removed all the caches
> 
> I think we're already using `nscd` in that way, since all the TTLs in `/etc/nscd.conf` are set to 0.
