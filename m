From: "Stupremee" <Stupremee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman oci-containers won't start on ZFS
Date: Wed, 10 Nov 2021 07:31:25 +0000
Message-ID: <145261.c964855713@nixpkgs.nixlore.dev>
In-Reply-To: <145261@nixpkgs.nixlore.dev>
References: <145261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145261#issuecomment-964855713
X-GitHub-Login: Stupremee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to configure Podman to use the ZFS storage driver as explained [here](https://www.jwillikers.com/podman-with-btrfs-and-zfs). This can be configured in Nix like this:

```nix

  virtualisation = {
    containers.enable = true;
    containers.storage.settings.storage = {
      driver = "zfs";
      graphroot = "/var/lib/containers/storage";
      runroot = "/run/containers/storage";
    };

    oci-containers.backend = "podman";

    podman = {
      enable = true;
      extraPackages = [ pkgs.zfs ];
    };
  };

```
