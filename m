From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Sat, 11 Feb 2023 07:43:45 +0000
Message-ID: <214840.c1426650622@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1426650622
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OTOH we have `python39`/`python310`/etc. We also have `php80Extensions`/`php81Extensions`/etc. The grouping happens for "sub-packages", i.e. python modules.

That seems like a fair mental model: we do not group different versions of the same tool under a single symbol. I am a little curious why then we have `php80Extensions` as opposed to `php80.extensions` like `terraform.plugins`, but that is orthogonal to this discussion, and more targets `nextcloud25Packages`.

> No. Right now there's a safeguard that assumes that `pkgs.nextcloud` doesn't exist anymore (it existed in the past before versioned attributes were introduced) *_unless_ `services.nextcloud.package` was manually set (i.e. not with prio from `mkDefault`. This ensures that the version selection magic doesn't break with overlays declaring a `nextcloud` attribute), so I'm not really keen on re-adding `pkgs.nextcloud`.

I actually thing there is a large amount of value in having a "default" `pkgs.nextcloud` symbol. This seems to have a well defined meaning for both unstable (latest stable upstream release) and stable (pinned upstream release). But that is best left to a different pr/issue, as the goal here is about `mkDerivation`, and there may be context I am missing.

> So when you'll only search for nextcloud you'll see a single symbol vs you see several symbols that make it obvious that we have versioned attrs here?

yeah, this all "felt" intuitive to me, but if this is the first place in nixpkgs that we have version attrs, I do not think this is the place to trial it.
