From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sat, 03 Oct 2020 10:42:54 +0000
Message-ID: <98316.c703083702@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-703083702
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If this patch won't be upstreamable, what would be the benefit?
> 
> The point is to be able to install files to `$out/etc` but be able to load them from `/etc`. Most distros do not have this problem since they install everything to FHS tree.

I understand the _need_ for the patch. I only argue that hard-coding `/etc/` in `config.h` or a similar hack should be good enough, vs doing it nicely by patching `meson.build` with well explained meson options etc. [@pbogdan's "hack"](https://github.com/pbogdan/nixpkgs/commit/42a09f063165f1173fcce3bb301ce455b3b4cc52#diff-5bfd5b604bdcddab3f170e85e3a2f7cdR121-R129) is similar to what I prescribed (hardcoding `/etc/` [here](https://gitlab.gnome.org/GNOME/gdm/blob/265b152f7a861946e0281e681bb02341b06af1a2/meson.build#L203)) and looks good to me.
