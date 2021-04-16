From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Fri, 16 Apr 2021 19:09:12 +0000
Message-ID: <119362.c821504394@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-821504394
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would make sense to have it process `pkgList.bin` that is a shorter list than `pkgList.nonbin`.

Can we actually do that? The outer `buildEnv` will have `extraPrefix`, so you get an odd `share/texmf/bin/` folder. Then we are back to linking the files manually, at which point, I'd rather extend the current `bin/` hack to the other folders. It's certainly quick to do.

OTOH, generating the `ls-R` files and the hypenation patterns within `texmf`, and *omitting* `texmf` from the final output, sounds a lot better. No duplicate links, not even in your profile.

I'll follow your lead: if this is better done fast, I'll try the quick fix. Otherwise I'll experiment with the `ls-R` approach.

PS. I can quantify the duplicate links with the full scheme: links to `share/*` folders (11), then to `scripts` (28), `tex/generic` (311), `tex/generic/config` (uh... some multiple of the number of languages). Technically `web2c` is not a link yet, but it is very easy to make it so.
