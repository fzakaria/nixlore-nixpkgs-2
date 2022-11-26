From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extra-utils/util-linux: not reproducible
Date: Sat, 26 Nov 2022 09:42:11 +0000
Message-ID: <201145.c1328015180@nixpkgs.nixlore.dev>
In-Reply-To: <201145@nixpkgs.nixlore.dev>
References: <201145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201145#issuecomment-1328015180
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, so:
* local builds of `extra-utils` for me consistently don't have `dcgettext`
* local builds of `extra-utils` for you consistently do have `dcgettext`
* in the binary cache f58fea6249f0a31e3787dd4be539b917adfdfb7f doesn't have it
* in the binary cache 3928cfa27d9925f9fbd1d211cf2549f723546a81 does have it
* for both of us, `nix-build . -A util-linuxMinimal.lib --check` consistently doesn't have it.

For me, on f58fea6249f0a31e3787dd4be539b917adfdfb7f:

```
$ nix-build . -A util-linuxMinimal.lib
/nix/store/b630nmmdy0firqak9jxgiiyar4m9haxr-util-linux-minimal-2.38.1-lib
$ nix-build ./nixos --arg configuration '{
  imports = [ ./nixos/modules/installer/cd-dvd/installation-cd-minimal.nix ];
}' -A config.system.build.extraUtils 
this path will be fetched (7.45 MiB download, 23.42 MiB unpacked):
  /nix/store/r3vphxah73v2vlgq39nj9r9p9swb8hjb-extra-utils
copying path '/nix/store/r3vphxah73v2vlgq39nj9r9p9swb8hjb-extra-utils' from 'https://cache.nixos.org'...
/nix/store/r3vphxah73v2vlgq39nj9r9p9swb8hjb-extra-utils
$ nix-build --check --keep-failed "$(nix-store -q --deriver ./result)" &>/dev/stdout | grep libblkid.so.1
'/nix/store/b630nmmdy0firqak9jxgiiyar4m9haxr-util-linux-minimal-2.38.1-lib/lib/libblkid.so.1.1.0' -> '/nix/store/r3vphxah73v2vlgq39nj9r9p9swb8hjb-extra-utils/lib/libblkid.so.1'
patching /nix/store/r3vphxah73v2vlgq39nj9r9p9swb8hjb-extra-utils/lib/libblkid.so.1...
```

... so for me it does seem to use `util-linuxMinimal.lib` to populate `extra-utils` (and indeed it doesn't have dcgettext in both places) - what does this look like for you?
