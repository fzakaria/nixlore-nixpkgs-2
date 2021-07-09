From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zrepl: ssh connection type not supported
Date: Fri, 09 Jul 2021 06:17:50 +0000
Message-ID: <129698.c876944178@nixpkgs.nixlore.dev>
In-Reply-To: <129698@nixpkgs.nixlore.dev>
References: <129698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129698#issuecomment-876944178
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
nixpkgs.overlays = let
    pkgsMaster = ( pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "7078db04e0dc300693b4856efa28b0e8efa638d7";
    # when you change the rev remember to set this to 52 zeroes and fill it
    # with the sha256 you get once you rebuild
    sha256 = "1dx1syqv6pz1w3bi6qw4i4r6c81rpwji5bxsvdljx12xi9mfyfvw";
    });

    masterOverlay = self: super: {
      master = super.callPackage import pkgsMaster { config = super.config; };
    };

  in
  [
    masterOverlay
    (self: super: {
        master1 = import pkgsMaster { overlays = []; };
        zrepl = self.master1.zrepl;
    })
  ];
```

with that snippet you can also use packages from master in your systemPackages
```nix
environment.systemPackages = with pkgs; [
	master.somepackage
];
```
