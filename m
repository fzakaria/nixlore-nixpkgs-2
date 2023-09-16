From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Sat, 16 Sep 2023 20:06:35 +0000
Message-ID: <199660.c1722306062@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1722306062
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> base16 hashes seem way more widespread in practice than base64/SRI, so I personally view SRI as a "less standard" approach.

I'm afraid I do not follow: 
1. base 16 being a documented (and widely-used) standard, does not make the proposal in this PR a standard
2. said proposal is to replace SRI as the format  `hash` accepts, with a bespoke superset of that (i.e. the hash's name followed by _any_ of a base16, “nix32,” or base64 encoding)

Moreover, that doesn't really address any of the issues I raised?  Anyone needing to deal with `hash` now has to know it's not actually SRI *on some fetchers*, has to write (a lot more) custom code if they expect to parse those strings, etc.

If you are trying to argue `hash` should *only* use `"${hashName}-${hexEncoding}`, that's not what this PR implements, and would break backwards-compatibility.

> _But I'm glad I got at least some feedback on this PR._

You are welcome.
