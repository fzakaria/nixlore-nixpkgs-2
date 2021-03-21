From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: Fix failing patch for Aarch32
Date: Sun, 21 Mar 2021 01:56:19 +0000
Message-ID: <117051.c803498771@nixpkgs.nixlore.dev>
In-Reply-To: <117051@nixpkgs.nixlore.dev>
References: <117051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117051#issuecomment-803498771
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only tend to do that for packages with a common infrastructure that multiple versions are built from. Apparently this used to be the case for gnutls until 33e7d721b6400aefacf1e138380836accc376229/#58611.

IMHO having conditions which only ever evaluate to the same result is an antipattern and should be avoided, but if it is to be expected that a `generic.nix` and multiple different gnutls versions will return, it might make sense to keep them around anyways.
