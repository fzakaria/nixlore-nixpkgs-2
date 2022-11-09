From: "usrfriendly" <usrfriendly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vial does not work with keyboard
Date: Wed, 09 Nov 2022 07:06:19 +0000
Message-ID: <193619.c1308305204@nixpkgs.nixlore.dev>
In-Reply-To: <193619@nixpkgs.nixlore.dev>
References: <193619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193619#issuecomment-1308305204
X-GitHub-Login: usrfriendly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, there's an egg on my face, but I'm not the only one to ever have this issue so I'll share the solution:
https://get.vial.today/manual/linux-udev.html

```
{ config, pkg, ... }:
{
  services.udev.packages = with pkgs; [
    vial
    via
  ];
}
```

solved this problem for the `vial` package, and the solution is identical for anybody having the same issue with the `via` package.

For a little more info, it's the system working as intended, I just didn't know what I was doing.
