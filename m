From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: easily build flatpaks and/or appimages
Date: Wed, 06 Jan 2021 05:06:34 +0000
Message-ID: <108103.c755081061@nixpkgs.nixlore.dev>
In-Reply-To: <108103@nixpkgs.nixlore.dev>
References: <108103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108103#issuecomment-755081061
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much y'all. I'm looking into nix-bundle right now, which seems to be exactly what I'm looking for. It's also accessible directly using nix via something like:
```
(import "${nix-bundle}/share/nix-bundle { nixpkgs = import <nixpkgs> { }; }).nix-bootstrap {
  target = import ./default.nix;
  run = "/bin/command";
}
```
It's not currently working for me, but in theory this is what I wanted.

I still think it'd be worth integrating more closely with nix (importing a nix file from a derivation feels kind of janky to me), but I'm fine with closing this.
