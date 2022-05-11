From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs28Packages.pdf-tools fails to build
Date: Wed, 11 May 2022 18:15:27 +0000
Message-ID: <172178.c1124134808@nixpkgs.nixlore.dev>
In-Reply-To: <172178@nixpkgs.nixlore.dev>
References: <172178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172178#issuecomment-1124134808
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a work around:

```nix
  emacsWithOverrides = (emacsPackagesFor emacs).overrideScope' (self: super: {
    pdf-tools = super.pdf-tools.overrideAttrs (orig: {
      CXXFLAGS = "-std=c++17";
    });
  });
```
