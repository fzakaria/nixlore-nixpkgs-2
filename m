From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Mon, 25 Jan 2021 08:18:26 +0000
Message-ID: <110442.c766636523@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-766636523
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What *exactly* is the problem we are trying to solve by including `unstable`? I see the point about repology, but there are ways around that.

How about this.

Last released version followed by a release date such as `0.5.4.20200108`

Pros:
1. no messing around with the `pname`
2. upgrades continue to work as expected for all cases
3. it's clear to a human reader that this is a snapshot
4. `parseDrv` and friends continue to work as normal

Cons:
1. Not easy to determine in a programmatic manner that this isn't a formally released version

For repology, we would then presumably show as being up to date as we are > latest official release. As soon as version `0.5.5` is released we are back to showing out of date as expected.
