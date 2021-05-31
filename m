From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of `pinentry` with "curses" flavour fails with due to missing `cairo-xlib` package
Date: Mon, 31 May 2021 17:58:08 +0000
Message-ID: <124753.c851618324@nixpkgs.nixlore.dev>
In-Reply-To: <124753@nixpkgs.nixlore.dev>
References: <124753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124753#issuecomment-851618324
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick fix you could try using this overlay : 
```nix
let
  pinentry_only_curses = self: super: {
    pinentry = super.pinentry.override {
      enabledFlavors = [ "curses" ];
    };
  };
in {
  nixpkgs.overlays = [
    pinentry_only_curses
  ];
}
```
I'll try to make a PR to the gnupg module.
