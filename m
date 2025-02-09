From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prowlarr: not working correctly without user
Date: Sun, 09 Feb 2025 22:25:15 +0000
Message-ID: <155475.c2646627799@nixpkgs.nixlore.dev>
In-Reply-To: <155475@nixpkgs.nixlore.dev>
References: <155475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155475#issuecomment-2646627799
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I was trying to setup prowlarr in a nixos-container and mount it's data directory so it could be persisted but this kept failing with [`Device or resource busy`](https://github.com/systemd/systemd/issues/29226). Searched arround a bit and it seems to be related to how [`DynamicUser`](https://0pointer.net/blog/dynamic-users-with-systemd.html) works in systemd and how it hardens the filesystem security.

Since prowlarr is [configured as a DynamicUser](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/prowlarr.nix#L34) this was able to allow the mount:

```nix
container."prowlarr".config = {...}: {
# ...
  systemd.services.prowlarr.serviceConfig.DynamicUser = lib.mkForce false;
  systemd.services.prowlarr.serviceConfig.User = "prowlarr";
  systemd.services.prowlarr.serviceConfig.Group = "prowlarr";
  systemd.services.prowlarr.environment.HOME = lib.mkForce null;
# ...
};
```
this or mounting the `/var/lib/private/prowlarr` instead `/var/lib/prowlarr`, which in this case is a symlink to the previous.

maybe this serves as a heads up for future systemd service implementations as DynamicUser and it's consequences
