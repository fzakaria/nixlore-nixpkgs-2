From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Tue, 28 Jun 2022 03:47:16 +0000
Message-ID: <179155.c1168185843@nixpkgs.nixlore.dev>
In-Reply-To: <179155@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#issuecomment-1168185843
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

> the implementation needs to be more careful to not entirely break existing systems.

I don't think this will cause any break since we have `mkCertOwnershipAssertion`. With `mkCertOwnershipAssertion`, `SupplementaryGroups` is redundant currently.

> Set the default group value (lib.mkDefault) to caddy for each required certificate as we do for other web servers

I agree. Will do.

> Add a note to the changelog

Since there is no break, it seems not needed.
