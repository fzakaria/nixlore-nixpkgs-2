From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Thu, 23 Jul 2020 06:29:29 +0000
Message-ID: <93450.c662840449@nixpkgs.nixlore.dev>
In-Reply-To: <93450@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#issuecomment-662840449
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

> Sorry I'm going to need some more time to review this.

Well, sure ;)

For information, I separated logically the commits so the review is easier one
by one. I don't really know how to simplify in another way.

> I'm hoping someone else can jump in and offer some review as well because it
> has been too many years since I've used mediatomb to be the only person
> reviewing this.

Hopefully, yes. That'd be great, the more eyes to look, the more improvments we can do ;)

In the mean time, do you have some time to review the less impactful diffs (the
ones the diff is built upon here)?

- #93226 (gerbera init at 1.5.0)
- #93048 (libupnp 1.12 -> 1.12.1)

----

> ... to be the one reviewing this...

Yes, that's why I opened tests around this. After touching so much part on
this, I wanted to prove I did not break anything both to the reviewers and me.
(Personally, I'm confident now ;)

So in those tests, I'm making sure both old and new mediatomb service still
starts.

Note that I did not add all the possible scenarios though. I was a bit wary of
the time too many checks would take.

I could still improve the testing, so we actually check:

- some part of the generated configuration (the parts that makes sense, for
  example the mediaDirectories, transcoding, ...).

- one "pattern" we can grep for in the service logs "Configuration check
  succeeded." This ones ensures the service will start (when it fails, the
  service is in failed state).

- "The Web UI can be reached by following this link:
  http://${interface}:${toString port}/" as well [1]. This ones actually is
  dependent on the declaration about interface and port so i'd say it's
  relevant.

[1] web ui is hard-coded to on by default. I did not open an option for it
because, well, the "diff" is long already...

Cheers,
