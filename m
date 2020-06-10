From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 14:32:23 +0000
Message-ID: <90051.c642049275@nixpkgs.nixlore.dev>
In-Reply-To: <90051@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#issuecomment-642049275
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $> ls /nix/store/5v1zvr531ndsd960g5iplb8g5ym7hxri-hamster-time-tracker-3.0.2/bin -A
> hamster  .hamster-wrapped  ..hamster-wrapped-wrapped
> ```
> 
> `..hamster-wrapped-wrapped` is an interesting name, but I guess it's up to the wrappers and not the individual package to do this saner when wrappers are combined with each other. upside_down_face

Alright, I was wrong; It seems that at least for now, it actually _is_ the package's responsibility to combine the wrappers properly. (See also https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438150835.)

For Python applications, the [manual advises](https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues-double-wrapped) to do that with
```nix
{
  #...

  dontWrapGApps = true;

  # Arguments to be passed to `makeWrapper`, only used by buildPython*
  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```
