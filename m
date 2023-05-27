From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: Add swayfx-wrapped
Date: Sat, 27 May 2023 20:30:07 +0000
Message-ID: <234243.c1565667961@nixpkgs.nixlore.dev>
In-Reply-To: <234243@nixpkgs.nixlore.dev>
References: <234243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234243#issuecomment-1565667961
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was still on the to-do list indeed, thanks for picking up the work!

Wouldn't it be easier to just do the following:
```
sway.override {
  sway-unwrapped = sway-unwrapped.overrideAttrs(oldAttrs: rec {
    pname = "swayfx"
    ...
  }
}
```
This is what i had prepared myself so far anyways. Since SwayFX is just regular Sway with extra effects on top of it, it's quite unlikely that that attribute set we provide to SwayFX is different from Sway.

A remaining challenge is that we do not pass the actual wrapper options as defined in the Sway module to the SwayFX wrapper. Those are the `extraSessionCommands`, `extraOptions`, `withBaseWrapper` and `withGtkWrapper`, that you can set in the Sway module. Without them, the wrapper has no purpose in my opinion.

For this we might have to change the Sway module, that if a non-null package is provided, the wrapper options will be passed to it. @primeos as the maintainer of the Sway package and module, how do you think we should approach this?
