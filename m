From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Sat, 06 May 2023 17:16:04 +0000
Message-ID: <226088.rc1186723445@nixpkgs.nixlore.dev>
In-Reply-To: <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.patch.32866f8d5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1186723445
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -7,25 +7,20 @@ let
> [...]
> -  }) cfg.devices;
> -
> -  folders = mapAttrsToList ( _: folder: {
> -    inherit (folder) path id label type;
> -    devices = map (device: { deviceId = cfg.devices.${device}.id; }) folder.devices;
> -    rescanIntervalS = folder.rescanInterval;
> -    fsWatcherEnabled = folder.watch;
> -    fsWatcherDelayS = folder.watchDelay;

Since these weren't inherited from `folder` along with `path`, `id`, `label` and `type`, I think a module rename is required.
