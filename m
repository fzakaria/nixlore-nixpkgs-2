From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Sun, 09 Jan 2022 17:35:08 +0000
Message-ID: <151357.c1008341664@nixpkgs.nixlore.dev>
In-Reply-To: <151357@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#issuecomment-1008341664
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there some rule that says we need to change `sha256 = ...` to `hash = ...`?

Shortest answer:

No.

Long answer: Most of fetchers support `hash` as well as `sha256`. I think `hash` is preferrable because it is more future-proof: what if we need `sha512` sums in the future? Not a long time ago we employed `md5` attributes, and there is some legacy support for it afaicr.

And the SRI format is because the new `nix` tool uses it.

This way, I think we should change to `hash` attribute always when possible. The only serious blocker is some old fetchers (fetchsvn, fetchbower etc.) that were not updated yet.
