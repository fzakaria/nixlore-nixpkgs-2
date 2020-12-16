From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups crashing
Date: Wed, 16 Dec 2020 09:48:55 +0000
Message-ID: <107011.c746004468@nixpkgs.nixlore.dev>
In-Reply-To: <107011@nixpkgs.nixlore.dev>
References: <107011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107011#issuecomment-746004468
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something like
```nix
{
  nixpkgs.overlays = [
    (self: super: {
      cups = (import (fetchTarball https://github.com/NixOS/nixpkgs/archive/release-20.09.tar.gz) {}).cups;
    })
  ];
}
```
should work, I think
