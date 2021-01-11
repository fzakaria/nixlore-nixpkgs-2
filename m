From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages are still built against zfsStable when boot.zfs.enableUnstable
Date: Mon, 11 Jan 2021 16:55:45 +0000
Message-ID: <109031.c758084589@nixpkgs.nixlore.dev>
In-Reply-To: <109031@nixpkgs.nixlore.dev>
References: <109031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109031#issuecomment-758084589
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed this as well and there is no solution unless nixpkgs adopts USE flags (cf. #56227) or the new module system for packages (cf. https://cfp.nixcon.org/nixcon2020/talk/K89WJY) is finalized.  The same issue applies to
```nix
{
  nix.package = pkgs.nixFlakes;
}
```
This will also not be respected if a package explicitly has `nix` as a dependency.  One possible solution is the steamroller approach to just globally override `zfs` with `zfsUnstable` in an overlay
```nix
{
  nixpkgs.overlays = [ (final: prev: {
    zfs = final.zfsUnstable;
  }) ];
}
```
This will of course start rebuilding everything that depends on `zfs`.
