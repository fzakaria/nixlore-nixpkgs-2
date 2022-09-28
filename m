From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Wed, 28 Sep 2022 09:39:18 +0000
Message-ID: <191171.c1260650771@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1260650771
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanna reiterate that this should not default to `true`. This causes quite annoying breakage downstream where completely harmless uses of the `meta` attribute in *dowstream* derivations are broken, e.g. adding new attributes for limited downstream usage. There is no reason why we need to pester downstream users with this when we check our packages in CI.
