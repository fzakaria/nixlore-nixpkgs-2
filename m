From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Wed, 05 Apr 2023 05:23:27 +0000
Message-ID: <223390.c1496934234@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1496934234
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `master` / `haskell-updates` provides stack-2.9.1 as the top-level `stack` attribute (even though the latest release of `stack` is 2.9.3), and it uses hpack-0.35.2.

Upstream `stack` uses the following hpack versions:

- stack-2.9.1: hpack-0.35.0
- stack-2.9.3: hpack-0.35.1

I've just pushed cbc30e4bbc3 in https://github.com/NixOS/nixpkgs/pull/223827, which drops `stack`'s hpack dependency to 0.35.0, in-line with upstream `stack`.  This should make sure people getting `stack` from Nixpkgs use a compatible `hpack` version with people that get stack from upstream.

I'm going to keep this issue open in case anyone is able to send a PR implementing some sort of test in Nixpkgs that upstream stack and our stack use the same hpack version.
