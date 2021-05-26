From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: build with nss by default for signature support
Date: Wed, 26 May 2021 16:24:58 +0000
Message-ID: <124294.c848915402@nixpkgs.nixlore.dev>
In-Reply-To: <124294@nixpkgs.nixlore.dev>
References: <124294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124294#issuecomment-848915402
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Not sure about this: As long as poppler can be substituted from cache, that doesn't make a difference because of utils being a different output, right? But as soon as it needs to be built locally, then utils are always getting built although they're not necessary (and then probably garbage-collected away at the next run).

So I'd prefer to leave it like this and get the backport to 21.05 in before release.
