From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.4.2 -> 5.5.2
Date: Sat, 29 Jan 2022 23:43:14 +0000
Message-ID: <156291.c1025008209@nixpkgs.nixlore.dev>
In-Reply-To: <156291@nixpkgs.nixlore.dev>
References: <156291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156291#issuecomment-1025008209
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use this much anymore, but I'll at least help kick the tires a bit!

As for the change:

Generally LGTM and I like making helpers for the fetching too :).

I kinda liked the version info at the top, so when updating this it's (more) obvious what needs to be checked and easy enough to find.
But since you're volunteering to be a maintainer whatever you think works best sounds good to me.

As a tip, I used to put `passthru = { inherit srcs; }` or similar in `meta` and then build them all in a row with `-Q -k` (I think? -- be quiet (other than the hash error), keep going, maybe `-j1` too to do one at a time so there aren't any interleaved outputs, forget if that's needed) to get it to spit out all the new hashes when bumping versions (evaluating `swift.srcs`).  Might be better way to do this but thought I'd share in case that helps.

Building presently... will poke at the output at least!

Thanks for submitting this and tackling these changes!
