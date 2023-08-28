From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud 21 -> 22 upgrade fails during upgrade of files app on 21.05
Date: Mon, 28 Aug 2023 02:00:47 +0000
Message-ID: <133021.c1694885275@nixpkgs.nixlore.dev>
In-Reply-To: <133021@nixpkgs.nixlore.dev>
References: <133021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133021#issuecomment-1694885275
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lenaxia
> Can you elaborate more on what you did for the bind-mount situation? I'm seeing this issue in 26->27 now

Yes.  Hope this helps a month later. :grimacing: 

In my case, I have a separate drive for my nextcloud data (`/dev/disk/by-label/ncdata`).  To better manage rollbacks, I customized the nextcloud package/module so I could organize each versions state in a different folder (e.g. `/srv/nextcloud/{24,25,26,etc}`).  This way, an upgrade to v25 only affects the state in its version folder, not the state needed by v24.  I initially tried to use a symlink to mount the `ncdata` drive once (at `/srv/nextcloud/ncdata`), and have it accessible as a symlink `/srv/nextcloud/{24,25,26}/data` for any single container of nextcloud I started.  This is the backstory, it likely doesn't apply to you, but might help when making sense of my solution.

### My bind-mount solution.

#### 1. Mount data drive

In my `hardware-configuration.nix`, I mount the data drive at `/srv/nextcloud/ncdata`, then use a bind-mount to reuse that mountpoint inside, e.g., nextcloud v25 container.  If you don't have a separate drive, then my changes to `hardware-configuration.nix` can be ignored.

```nix
# hardware-configuration.nix
{ ... }: {
  fileSystems."srv/nextcloud/ncdata" = {
    device = "/dev/disk/by-label/ncdata";  # Use your disk.
    fsType = "ext4";
  };
}
```

#### 2. Bind-mount

```nix
# container/nextcloud/default.nix
# This file included in "configuration.nix".imports

{ config, pkgs }:

let
  home = "/data";
  hostDir = "/srv/nextcloud";
  nextcloudVersion = 25;

in {
  containers.nextcloud = {
    autoStart = true;

    bindMounts = {
      # Where nextcloud state is kept.
      "${home}" = {
        hostPath = "${hostDir}";
        isReadOnly = false;
      };

      # Where nextcloud data is kept (e.g. user files).
      # Effectively uses a linux bind-mount to make /srv/nextcloud/ncdata available where nextcloud app expects to find it.
      "${home}/${toString nextcloudVersion}/data" = {
        hostPath = "${hostDir}/ncdata";
        isReadOnly = false;
      };
    };
  };

  config = {
    services.nextcloud = {
      home = "${home}/${toString nextcloudVersion}";
      # Upon reflection, I probably could have refactored nextcloudVersion into the bindMounts.

      # Other nextcloud configuration here.
    };
  };
}
```

#### 3. Make sure permissions on nextcloud data are correct.

I configured my container to use uid:gid 999:999 for the nextcloud service, though I seem to have misplaced where I specified that setting, cause I can't find it now. :face_with_head_bandage:  *edit: looks like user `nextcloud` in my container is user 999 on my host.  Your setup might differ.*

Anyway, on the host (not the container), I ran `sudo chmod -R 999:999 /srv/nextcloud/ncdata` to ensure all file permissions were correct and accessible for my nextcloud service.

To finish, I then spun up my nextcloud v25 container and confirmed it was working.  Then I updated my nextcloud container configuration to `nextcloudVersion = 26`, and rebuilt my NixOS configuration.

Probably more details than you wanted, but hopefully what you were looking for is in there.
