From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups crashing
Date: Wed, 16 Dec 2020 19:56:36 +0000
Message-ID: <107011.c746919815@nixpkgs.nixlore.dev>
In-Reply-To: <107011@nixpkgs.nixlore.dev>
References: <107011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107011#issuecomment-746919815
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah if you replace "release-20.09" by "nixos-20.09" in my suggestion it should not need to fetch (too many) any additional packages, if you import <nixos-20.09> elsewhere..
But you should be able to just use
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      cups = super.stable.cups;
    })
  ];
}
```
(didn't test though)

Seems kind of strange to me to add `stable` to the package set itself though (even though it works I guess).
I would just bind it at the top of your configuration with a `let stable = ...  in`.
