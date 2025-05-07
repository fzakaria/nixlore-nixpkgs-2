From: "mbleichner" <mbleichner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Wed, 07 May 2025 17:54:55 +0000
Message-ID: <126590.c2859622299@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-2859622299
X-GitHub-Login: mbleichner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add to the heap:

I recently switched from Arch to NixOS and i noticed that using KDE feels a lot more sluggish on NixOS. For example, opening the volume controls from the systray takes between 1-3 seconds, whereas on Arch, it opens instantly.

Looking at `strace -f plasmashell --replace`, it looks like KDE tries to locate some theme-related files in `/usr/share/plasma/desktoptheme`. But since on NixOS there is no such directory, instead it has to scan a ridiculous amount of packages in the Nix store. Probably the ones in `$XDG_DATA_DIRS` if I had to guess?

Unfortunately, modifying `$XDG_DATA_DIRS` has no effect, because it seems like the search paths are hardcoded in the binary wrapper, as can be seen in `cat /run/current-system/sw/bin/plasmashell`.

But: if I instead run the wrapped `plasmashell` binary like this:
```bash
export XDG_DATA_DIRS=/run/current-system/sw/share
/nix/store/798w8paybhmw3k8ylg4dfqc51mm3nhki-plasma-workspace-6.3.4/bin/.plasmashell-wrapped --replace
```
it actually respects the modified `$XDG_DATA_DIRS` and runs a lot smoother (some things look broken, though)
