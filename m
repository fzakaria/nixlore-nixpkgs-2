From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 28 Aug 2024 15:29:18 +0000
Message-ID: <256296.c2315677769@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-2315677769
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still thinking about this because it seems like such low-hanging fruit.

Storing the `meta.license` attribute would get us 90% there, create almost no rebuild past the initial one, and limit the size growth of the .drv. It seems such an obvious trade to me.

The proposed alternatives are interesting but require patching Nix, changing the binary cache protocol, or deploying new infrastructure. These ideas require one or two orders of magnitude more effort to get out there, and so far, I haven't seen anybody decide to tackle them.

This is the typical "perfect is the enemy of good" situation; everybody jumps in with their ideal opinions. Now, almost one year later, nothing happens. We could have benefited from the hacky solution already.
