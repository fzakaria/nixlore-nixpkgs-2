From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Thu, 06 Apr 2023 09:14:25 +0000
Message-ID: <187791.c1498742227@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1498742227
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@surfaceflinger 
```nix
{ pkgs, ... }: {
  nixpkgs.overlays = [(final: prev: {
    mesa-fix = let
      nixpkgs-fix = builtins.fetchTarball {
        url = "https://github.com/nixos/nixpkgs/tarball/19be5ac0119740b050ddcfd8608691ebf65abf9e";
        sha256 = "0z38lf6gq8ciq5nlw9ziryi9j9klhwzz2xims10pgcwllbn3acw7";
      };
    in (import nixpkgs-fix { inherit (pkgs) system; }).mesa;
  } )];
  hardware.opengl = {
    package = pkgs.mesa-fix.drivers;
    package32 = pkgs.pkgsi686Linux.mesa-fix.drivers;
  };
}
```

You can test it with something like this, basically you don't have to rebuild all of the packages that depend on mesa, just the system one.

Also by just setting LD_LIBRARY_PATH stuff like EGL still didn't work, for example `es2_info`, but overriding mesa worked, IDK why.
