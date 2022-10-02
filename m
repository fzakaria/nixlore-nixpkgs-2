From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Sun, 02 Oct 2022 13:27:38 +0000
Message-ID: <191171.c1264644311@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1264644311
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can tell you exactly how to make this change without breaking downstream, but I don’t think I was ever asked. Rather, my objections were ignored as irrelevant and then people started complaining that their setups broke.

Some approaches:

* Don’t flip the flag outright, set it to `"warn"` and display a warning when the typecheck fails, with a link to some nice instructions how to fix this.
* Change the check to allow extra fields in `meta`; this could potentially clash with future field additions of course, but it would not break any downstream right now and could be refined at a later date.
