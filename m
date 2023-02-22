From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: allow mostly-static builds targeting Darwin
Date: Wed, 22 Feb 2023 13:00:57 +0000
Message-ID: <214611.c1439979118@nixpkgs.nixlore.dev>
In-Reply-To: <214611@nixpkgs.nixlore.dev>
References: <214611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214611#issuecomment-1439979118
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have a working Nixpkgs expression for building "static" executables targeting Darwin (on Darwin only).
```nix
let sys = "x86_64-darwin";
in import <nixpkgs> {
  localSystem = sys;
  crossSystem = {
    isStatic = true;
    system = sys;
  };
  overlays = [
    (self: super: {
      darwin = super.darwin // {
        Libsystem = super.buildPackages.darwin.Libsystem;
        LibsystemCross = super.buildPackages.darwin.Libsystem;
      };

      libcCross = super.buildPackages.darwin.Libsystem;

      targetPackages = self;
    })
  ];
}
```
