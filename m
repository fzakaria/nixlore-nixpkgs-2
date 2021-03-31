From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Wed, 31 Mar 2021 01:05:37 +0000
Message-ID: <113903.c810677645@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-810677645
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to try oomd right now:
```nix
{ pkgs, config, lib, ... }:

{
  systemd.package = pkgs.systemd.override { withOomd = true; };
  systemd.additionalUpstreamSystemUnits = [ "systemd-oomd.service" ];
  
  # oomd requires swap to be configured before it can run;
  # need to check for swapDevices mostly so that vm doesn't fail.
  systemd.services.systemd-oomd = {
    wantedBy = lib.mkIf (config.swapDevices != []) [ "multi-user.target" ];
    after = [ "swap.target" ];
    aliases = [ "dbus-org.freedesktop.oom1.service" ];
  };
  
  # ids should be replaced eventually with something sane
  users.groups.systemd-oom.gid = 666;
  users.users.systemd-oom = {
    uid = 666;
    group = "systemd-oom";
    isSystemUser = true; # seems to be required now
  };
 
  systemd.slices."-".sliceConfig.ManagedOOMSwap = "kill";
}
```
