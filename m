From: "sandangel" <sandangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.0 -> 0.25.1
Date: Tue, 31 May 2022 07:30:19 +0000
Message-ID: <175243.c1141767791@nixpkgs.nixlore.dev>
In-Reply-To: <175243@nixpkgs.nixlore.dev>
References: <175243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175243#issuecomment-1141767791
X-GitHub-Login: sandangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working for me,

```nix
  home.packages = with pkgs; [
    (let src = fetchgit {
      url = "https://github.com/leungbk/nixpkgs";
      sparseCheckout = ''
        pkgs/applications/terminal-emulators/kitty
      '';
      rev = "f3c611217c8973317b671c95274bcb5e86de0527";
      sha256 = "sha256-6a3FntHp8VNTe4ZJEZoOM0chHd40jUA7gjEafZimD1s=";
    };
    in callPackage "${src}/pkgs/applications/terminal-emulators/kitty" {
      inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
    })
  ];
```

I'm using the aarch64-linux VM on mac m1 

Not sure why did I have to add `darwin.apple_sdk` though.
