From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2.1.4 -> unstable-2022-05-17
Date: Tue, 07 Jun 2022 17:03:45 +0000
Message-ID: <175809.c1148935845@nixpkgs.nixlore.dev>
In-Reply-To: <175809@nixpkgs.nixlore.dev>
References: <175809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175809#issuecomment-1148935845
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone is just anxious to try https://github.com/openzfs/zfs/pull/13532 (zfs-2.1.5 patchset):

```nix
{
  boot.kernelPackages = pkgs.linuxPackages_zen;
  boot.zfs.enableUnstable = true;
  nixpkgs.overlays = [
    (self: super: {
      linuxPackages_zen = super.linuxPackages_zen.extend
        (lpSelf: lpSuper: {
          zfsUnstable = lpSuper.zfsUnstable.overrideAttrs (attrs: {
            src = self.fetchFromGitHub {
              owner = "tonyhutter";
              repo = "zfs";
              sha256 = "sha256-0sNMGFx/Nb2UoJljL/8bHbtHm0/U2aBvdymcSXsIGvg=";
              rev = "543b84c329dfc73d73293447b7dbc4d0755cb901"; #zfs-2.1.5-hutter
            };
            meta.broken = false;
          });
        });
    })
  ];
}
```
