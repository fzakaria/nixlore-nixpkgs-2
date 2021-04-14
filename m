From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Wed, 14 Apr 2021 13:16:54 +0000
Message-ID: <119135.c819510460@nixpkgs.nixlore.dev>
In-Reply-To: <119135@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135#issuecomment-819510460
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the actual issue with the path here? It is working just fine on my system, although both my core and hyperkitty are set to use postgres not sqlite.
> Recent mailman-web has set BASE_DIR to /opt/mailman/web, so it would look there for everything where we weren't explicitly setting the PATH, including the SQLite database. I think the best way forward here will be to add a way to override BASE_DIR, and probably get that upstream.

Do we not just need to set BASE_DIR [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/mailman.nix#L18)? Surely that would be sufficient? Otherwise I'll go read the config schema and find something specific to the db.

> By the way, was there a reason you went for an update to another unstable version when there was a release in Jan 2021 with only 8 commits since? Was there something you needed in one of those commits?

The commit/revision referenced by this PR includes a change I committed upstream to remove an error on startup. I felt it was worth using the newest commit and I reviewed the changes between 0.0.2 and master.
