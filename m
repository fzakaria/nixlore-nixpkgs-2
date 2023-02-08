From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Wed, 08 Feb 2023 14:18:12 +0000
Message-ID: <214840.c1422670187@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1422670187
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> like, pkgs.python

OTOH we have `python39`/`python310`/etc. We also have `php80Extensions`/`php81Extensions`/etc. The grouping happens for "sub-packages", i.e. python modules.

> to confirm, the "semantics of the module" that change could be as simple as a single character:

No. Right now there's a safeguard that assumes that `pkgs.nextcloud` doesn't exist anymore (it existed in the past before versioned attributes were introduced) **unless* `services.nextcloud.package` was manually set (i.e. not with prio from `mkDefault`. This ensures that the version selection magic doesn't break with overlays declaring a `nextcloud` attribute), so I'm not really keen on re-adding `pkgs.nextcloud`.

Other than that, `nextcloud.26` won't work anyways because the first char of an identifier must not be a number in Nix.

> this could just be me, but "easier for discovery" seems like pkgs.nextcloud: everything lives in that one symbol.

So when you'll only search for nextcloud you'll see a single symbol vs you see several symbols that make it obvious that we have versioned attrs here?
