From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud 21 -> 22 upgrade fails during upgrade of files app on 21.05
Date: Thu, 12 Aug 2021 20:21:47 +0000
Message-ID: <133021.c897942326@nixpkgs.nixlore.dev>
In-Reply-To: <133021@nixpkgs.nixlore.dev>
References: <133021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133021#issuecomment-897942326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I cannot reproduce this unfortunately. A few notes though:

* `camerarawpreviews` at 0.7.11 seems to be the only app from the list you pasted above that doesn't support Nextcloud 22 (0.7.12 does and was released a few days ago, though).
* On Nextcloud 22, `nextcloud-occ` tells me that the command is not defined when I run `nextcloud-occ app:upgrade files`
* Can you please try to reproduce this in a minimal environment? Ideally something like this (buildable via `nixos-build-vms`):
``` nix
{
  nxc = { lib, pkgs, config, ... }: {
    networking.firewall.allowedTCPPorts = [ 80 ];
    services.nextcloud = {
      enable = true;
      hostName = "nextcloud";
      package = pkgs.nextcloud21;
      config.adminpass = "foobar";
    };
  };
}
```

  It may make sense to give me some instructions what to do. After that, the machine can be turned off, `nextcloud` can be upgraded by changing the `package`-attribute, re-running `nixos-build-vms` and starting the VM with e.g. `QEMU_NET_OPTS="hostfwd=tcp::8080-:80" ./result/bin/nixos-test-driver --keep-vm-state --interactive`.

* I can only find older issues for the actual (I guess?) error, `The files of the app \"files\" were not correctly replaced before running the update`: https://github.com/nextcloud/server/search?q=%22The+files+of+the+app+%22files%22+were+not+correctly+replaced+before+running+the+update%22&type=issues

  Perhaps you may want to check if one of the solutions helps you. Also I guess it won't hurt to file a bug there if we don't get any further here.
