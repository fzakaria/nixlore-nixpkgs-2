From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extra-utils/util-linux: not reproducible
Date: Fri, 25 Nov 2022 22:23:45 +0000
Message-ID: <201145.c1327914450@nixpkgs.nixlore.dev>
In-Reply-To: <201145@nixpkgs.nixlore.dev>
References: <201145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201145#issuecomment-1327914450
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure f58fea6249f0a31e3787dd4be539b917adfdfb7f fails for you?
> It seems to succeed for me (comparing the version from the binary
> cache with my local version).

Yes. It still fails for me. Since my last comment I upgraded my NixOS
from 22.05 to 22.11. So the outcome is at least deterministic across
NixOS (pre)releases if not across different machines.

> On 3928cfa27d9, when I get
> /nix/store/mblyf06gzf7qxrpy79mwx88gx1mf4y6v-extra-utils from the
> binary cache, it fails. However, when I avoid the binary cache it does
> build reproducibly (`nix-store --delete` and adding `--no-substitute`
> to the `nix-build ./nixos`).

For me 3928cfa27d9 does not fail, i.e. the version built by me is the
same as from the binary cache.

However with f58fea6249f, I can confirm that the subsequent local builds
are reproducible.

> On 3928cfa27d9, `strings
> /nix/store/mblyf06gzf7qxrpy79mwx88gx1mf4y6v-extra-utils/lib/libblkid.so.1`
> (from the cache) shows `dcgettext`, while my locally-built one does
> not.

Yes, the version from the cache shows dcgettext.

> On f58fea6249f0a31e3787dd4be539b917adfdfb7f, `strings
> /nix/store/r3vphxah73v2vlgq39nj9r9p9swb8hjb-extra-utils/lib/libblkid.so.1`
> (from the cache) does not show `dcgettext`, which is consistent with
> my local build.
>
> When you build locally on f58fea6249f0a31e3787dd4be539b917adfdfb7f,
> does libblkid.so.1 have `dcgettext` or not?

Here, my local build shows dcgettext.

> if we focus on `libblkid.so.1` for a while, it seems that one comes
> from `util-linuxMinimal.lib` - does `strings $(nix-build . -A
> util-linuxMinimal.lib)/lib/libblkid.so | grep dcget` show dcgettext
> for either of those commits for you? For me it's never there.

I also don't see it with both commits. And

    nix-build . -A util-linuxMinimal.lib --check

succeeds. So the version with dcgettext probably comes from somewhere
else.
