From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Wed, 20 Jan 2021 19:35:53 +0000
Message-ID: <108725.c763883651@nixpkgs.nixlore.dev>
In-Reply-To: <108725@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#issuecomment-763883651
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if adding an option is the right thing to do. pkgs already contains a number of kernel patches as packages. It looks like it's possible to create such a package and instruct the user in meta.longDescription to add it to boot.kernelPatch.

After some thought, it will probably not work because a patch is not a derivation and will not be listed in the package search. So let's forget about this.


---

A vm built with 
```nix
{ config, pkgs, lib, ...}: {
  config = {
    users.users.root.initialPassword = "root";
    console = {
      font = "Lat2-Terminus16";
      keyMap = "fr";
    };
    boot.kernelParams = [ "systemd.log_level=debug" ];
    networking.wireless.athUserRegulatoryDomain =true;
    boot.kernelPackages = pkgs.linuxPackages_latest;
  };
}
```
compiles and boots, so it looks good to me.

cc @NeQuissimus for a second, more informed, opinion.

If noone complains I'll merge next week or the week after.
