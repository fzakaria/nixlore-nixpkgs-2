From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Wed, 14 Apr 2021 13:47:49 +0000
Message-ID: <119135.c819532047@nixpkgs.nixlore.dev>
In-Reply-To: <119135@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135#issuecomment-819532047
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Recent mailman-web has set BASE_DIR to /opt/mailman/web, so it would
>> look there for everything where we weren't explicitly setting the
>> PATH, including the SQLite database. I think the best way forward
>> here will be to add a way to override BASE_DIR, and probably get that
>> upstream.
>
> Do we not just need to set BASE_DIR
> [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/mailman.nix#L18)?
> Surely that would be sufficient? Otherwise I'll go read the config
> schema and find something specific to the db.

It would not be sufficient, because other files in mailman-web's base.py
interpolate the value of BASE_DIR.  My new thinking though is that we
should just patch to set BASE_DIR to /var/lib/mailman-web in the
package, though, because that's the standard place for system services
from a distribution to install things.  Just like we'd set
--localstatedir=/var/lib/mailman-web if this had a configure script.
Upstream seems to mostly be targeting installation on top of existing
distributions, and uses a path by default that makes sense for that use
case.  And that's fine, but in our packaging we should set it to a
location that makes sense for us and our users, and that location is in
/var/lib.

>> By the way, was there a reason you went for an update to another
>> unstable version when there was a release in Jan 2021 with only 8
>> commits since? Was there something you needed in one of those
>> commits?
>
> The commit/revision referenced by this PR includes a change I
> committed upstream to remove an error on startup. I felt it was worth
> using the newest commit and I reviewed the changes between 0.0.2 and
> master.

Valid.  Let's update to that revision again in the next try, then. :)
