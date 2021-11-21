From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad is out of date
Date: Sun, 21 Nov 2021 18:43:44 +0000
Message-ID: <145730.c974871429@nixpkgs.nixlore.dev>
In-Reply-To: <145730@nixpkgs.nixlore.dev>
References: <145730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145730#issuecomment-974871429
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I use xmonad _0_17_0 services.x11.windowManager.xmonad

It doesn't seem to be possible easily with how the module is implemented at the moment. You could try using an overlay like this:


```nix
self: super: {
  haskellPackages = super.haskellPackages.override {
    overrides = hself: hsuper: {
     xmonad = self.xmonad_0_17_0;
     xmonad-contrib = self.xmonad-contrib_0_17_0;
     xmonad-extras = self.xmonad-extras_0_17_0;
    };
  };
}
```

The default xmonad version will change as soon as stackage (lts atm) changes it. We could contemplate ignoring stackage for xmonad to have a more cutting edge version, but this likely means more maintenance work.
