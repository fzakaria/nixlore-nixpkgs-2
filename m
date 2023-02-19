From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Sun, 19 Feb 2023 01:20:52 +0000
Message-ID: <149715.c1435808236@nixpkgs.nixlore.dev>
In-Reply-To: <149715@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#issuecomment-1435808236
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to do what's being done in this PR by adding this to my config:
```nix
# Jellyfin
services.jellyfin = {
  # enable = true; # TODO: Uncomment once NixOS/nixpkgs#149715 gets merged.
  user = "streamer";
  group = "data-members";
};

systemd.packages = [pkgs.jellyfin];
systemd.services.jellyfin = let
  cfg = config.services.jellyfin;
in {
  after = ["network.target"];
  wantedBy = ["multi-user.target"];

  serviceConfig = rec {
    User = cfg.user;
    Group = cfg.group;
    StateDirectory = "jellyfin";
    CacheDirectory = "jellyfin";
    ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";
  };
};
```

However the error remained the same:
```
[AVHWDeviceContext @ 0x1d12b40] cu->cuInit(0) failed -> CUDA_ERROR_NO_DEVICE: no CUDA-capable device is detected
Device creation failed: -542398533.
Failed to set value 'cuda=cu:0' for option 'init_hw_device': Generic error in an external library
Error parsing global options: Generic error in an external library
```

Running the command manually does work though (with `sudo -u streamer -g data-members`).
