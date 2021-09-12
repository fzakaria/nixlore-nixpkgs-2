From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Sun, 12 Sep 2021 13:18:19 +0000
Message-ID: <136340.c917634752@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-917634752
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My preferred solution would be to simply remove `zfsUnstable` altogether. As far as I can seee it mostly causes confusion (https://github.com/NixOS/nixpkgs/issues/109001, https://github.com/NixOS/nixpkgs/issues/109031) or people are surprised that it's actually unstable.

It's not too hard to pop in an overlay for the unstable version and those users who actually want to try out the unstable version should be more than capable to do so
```nix
{
  nixpkgs.overlays = [
    (final: prev:
      let
        version = "unstable-2021-08-30";
        src = final.fetchFromGitHub {
          owner = "openzfs";
          repo = "zfs";
          rev = "3b89d9518df2c7fd747e349873a3d4d498beb20e";
          sha256 = "sha256-YdY4SStXZGBBdAHdM3R/unco7ztxI3s0/buPSNSeh5o=";
        };
      in
      {
        linuxPackages_latest = prev.linuxPackages_latest.extend (lpFinal: lpPrev: {
          zfs = lpPrev.zfs.overrideAttrs (_: {
            name = "zfs-kernel-${version}";
            inherit src;
            meta.broken = false;
          });
        });
        zfs = prev.zfs.overrideAttrs (_: {
          name = "zfs-user-${version}";
          inherit src;
        });
      })
  ];
}
```
Maybe this should be offered as the `boot.zfs.enableUnstable` option in NixOS.
