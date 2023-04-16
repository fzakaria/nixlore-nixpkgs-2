From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BIND "dnssec-policy default" is a footgun with default NixOS settings
Date: Sun, 16 Apr 2023 13:49:22 +0000
Message-ID: <204391.c1510386526@nixpkgs.nixlore.dev>
In-Reply-To: <204391@nixpkgs.nixlore.dev>
References: <204391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204391#issuecomment-1510386526
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related, using DNSSEC with `inline-signing yes;` will also not work when the zone file is a symlink to the Nix store, because bind will try to create `zone.jnl`, `zone.signed` and `zone.signed.jnl` in the same directory. It seems like, in order to support DNSSEC out of the box, we'd also need an option to copy zone files to `/etc` or something.
