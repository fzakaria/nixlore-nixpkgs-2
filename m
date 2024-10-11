From: "bohendo" <bohendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: contents completely replaces /bin
Date: Fri, 11 Oct 2024 20:49:11 +0000
Message-ID: <129007.c2408103181@nixpkgs.nixlore.dev>
In-Reply-To: <129007@nixpkgs.nixlore.dev>
References: <129007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129007#issuecomment-2408103181
X-GitHub-Login: bohendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this problem because by `fromImage` had a symlink `bin -> usr/bin`. This comment on issue #240919 points out that normal directories are merged as you'd expect but symlinks are overwritten entirely.

I had trouble with the suggestions in the above issue and [related discussion](https://discourse.nixos.org/t/building-on-dockerfile-based-images/29583/17). Solution I have now is to just repair the symlinks at the beginning of my entrypoint script eg:

```
    # fix clobbered symlinks from the base image
    for f in /usr/bin/*; do /bin/ln -s $f /bin/$(/bin/basename $f) 2>/dev/null || true; done
    for f in /usr/lib/*; do /bin/ln -s $f /lib/$(/bin/basename $f) 2>/dev/null || true; done
```

I needed to use the full path to ln & basename here (provided by nix coreutils) bc, before fixing the symlink to `/usr/lib/x86_64-linux-gnu`, all base image binaries in `/usr/bin/` were broken and earlier in my path than `/bin` stuff.
