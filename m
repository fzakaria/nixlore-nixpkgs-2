From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Streaming `toPretty`
Date: Mon, 28 Sep 2020 15:49:36 +0000
Message-ID: <98761.r497666810@nixpkgs.nixlore.dev>
In-Reply-To: <98761@nixpkgs.nixlore.dev>
References: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761#pullrequestreview-497666810
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is basically my comment on the other PR, but times 100, since `toPretty` is a monster now. I count these responsibilities:

* handling failing subexpressions
* recursion limit detection/limiting
* pretty printing of values (the original functionality)
* multiline printing & indentation
* streaming of the output

I don’t think this is viable.

We have a lazy functional language here, so we should be able to split this up into at least 3 different, orthogonal functions that compose nicely, instead of one giant blob of interleaved responsibilities.
