From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk17_headless still installs Zulu v16 jdk on aarch64-darwin
Date: Thu, 11 Nov 2021 18:23:11 +0000
Message-ID: <145522.c966525224@nixpkgs.nixlore.dev>
In-Reply-To: <145522@nixpkgs.nixlore.dev>
References: <145522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145522#issuecomment-966525224
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the entry in all-packages.nix is 
```
  openjdk17 =
    if stdenv.isDarwin then
      callPackage ../development/compilers/openjdk/darwin { }
    else
      callPackage ../development/compilers/openjdk/17.nix {
        openjfx = openjfx15;
        inherit (gnome2) GConf gnome_vfs;
      };
```
and openjdk/darwin is still at 16 for some reason https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/darwin/default.nix @marsam
