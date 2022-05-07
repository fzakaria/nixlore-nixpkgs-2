From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sat, 07 May 2022 23:26:56 +0000
Message-ID: <155121.c1120315550@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1120315550
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ve never used MongoDB in production, but the [documentation](https://www.mongodb.com/docs/manual/release-notes/5.0-upgrade-standalone/) suggests that a 3.4 user cannot upgrade directly to 5.0 and must instead successively upgrade to 3.6, 4.0, 4.2, 4.4, and then 5.0, running `setFeatureCompatibilityVersion` at each step. Therefore, we’ll need a sufficiently long transition window in which all of those intermediate releases are buildable before we can start removing the old ones.

Oh crap, I forgot about this, it may be possible to dump and restore but is not too much feasible with big ass databases.

And indeed, containers may be a solution to "port" the data itself to the new version, obviously with backups (same for dump).

I do not know how depreciation works in nixpkgs, maybe we can show a message when user changes the service package to 3.X? Or put a note in the release changelog...
