From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Fri, 25 Sep 2020 08:12:23 +0000
Message-ID: <98629.c698790696@nixpkgs.nixlore.dev>
In-Reply-To: <98629@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#issuecomment-698790696
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if libraries like imagemagick can work without fontconfig when the image manipulation does not use texts

Yes, they do:
```
$ unshare -rm
# /run/current-system/sw/bin/mount --bind /var/empty /etc
# nix run nixpkgs.imagemagick
# convert -background white -fill black logo: /scratch/test1.png
# convert -background white -fill black label:test /scratch/test2.png
Fontconfig error: Cannot load default config file
convert: unable to read font `helvetica' @ error/annotate.c/RenderFreetype/1367.
convert: no images defined `/scratch/test2.png' @ error/convert.c/ConvertImageCommand/3226.
```
`test1.png` is created and looks fine.

> It's interesting that `profiles/minimal.nix` contains `environment.noXlibs = mkDefault true;` but `profiles/headless.nix` does not. Perhaps this PR should instead be the introduction of that option assignment to `headless.nix`?

<opinion>`headless.nix` is very weird anyway. My interpretation of "headless" is a machine that doesn't have a display attached; but this module disables the serial console, even though a serial console is particularly useful on such machines! </opinion>

I suppose this is a matter of policy in the end: should a NixOS with a blank config be featureful or minimal by default? I think I lean towards minimalness, but of course that isn't up to me alone to decide :)
