From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add pinentry to systemPackages
Date: Sat, 13 Jun 2020 15:09:37 +0000
Message-ID: <90214.c643636312@nixpkgs.nixlore.dev>
In-Reply-To: <90214@nixpkgs.nixlore.dev>
References: <90214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90214#issuecomment-643636312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered a related issue once where I wanted to be able to have 3 different types of `pinentry` programs - the attributes: `pinentry-gtk2`, `pinentry-curses` & `pinentry` but the workaround I've found necessary for that was:

```nix
    environment.extraSetup = ''
      ln -s ${pkgs.pinentry-gtk2}/bin/pinentry $out/bin/pinentry-gtk-2
      ln -s ${pkgs.pinentry-curses}/bin/pinentry $out/bin/pinentry-curses
      ln -s ${pkgs.pinentry}/bin/pinentry $out/bin/pinentry-tty
      ln -s $out/bin/pinentry-tty $out/bin/pinentry
    '';
```
