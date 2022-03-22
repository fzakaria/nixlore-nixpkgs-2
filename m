From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvirt: 7.10.0 -> 8.1.0
Date: Tue, 22 Mar 2022 08:31:23 +0000
Message-ID: <164140.c1074876298@nixpkgs.nixlore.dev>
In-Reply-To: <164140@nixpkgs.nixlore.dev>
References: <164140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164140#issuecomment-1074876298
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm suspecting the bump to libvirtd 8.1 to have broken vagrant-libvirt (because it might not be targeting this new version yet), I opened https://github.com/vagrant-libvirt/vagrant-libvirt/issues/1471 against the upstream project to gather more information.

Meanwhile, I have to downgrade to be able to continue using `vagrant` against libvirt:

```
  virtualisation = {
    libvirtd = let
      patchedPkgs = import (builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/02a5f5cf89b0962173e16a4c9d361b84351ac4c4.tar.gz";
        sha256 = "1z8randgl3dby6zdcaiwhpsl89nccj2zhql3gijafx4gvjhv1yim";
      }) {};
    in {
      enable = true;
      package = patchedPkgs.libvirt;
    };
  };
```
