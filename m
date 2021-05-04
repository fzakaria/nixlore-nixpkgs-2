From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 04 May 2021 19:34:06 +0000
Message-ID: <121728.c832191361@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832191361
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

umask isn't available on path in ExecStartPre

```
May 04 19:27:05 nixos systemd[1]: Starting Dendrite Matrix homeserver...
May 04 19:27:05 nixos systemd[607]: matrix-dendrite.service: Failed to locate executable umask: No such file or directory
May 04 19:27:05 nixos systemd[607]: matrix-dendrite.service: Failed at step EXEC spawning umask: No such file or directory
```

If you want to test (for this PR), you first need to generate a private key:
`nix-shell -p matrix-dendrite --command "generate-keys --private-key matrix_key.pem"`

You can use nixos-shell with the following vm.nix
```
{ pkgs, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_latest;
  virtualisation.qemu.networkingOptions = [
    # We need to re-define our usermode network driver
    # since we are overriding the default value.
    "-net nic,netdev=user.0,model=virtio"
    # Than we can use qemu's hostfwd option to forward ports.
    "-netdev user,id=user.0,hostfwd=tcp::8008-:8008"
  ];
  nixos-shell.mounts = {
    mountHome = false;
    mountNixProfile = false;
    cache = "none"; # default is "loose"
  };
  services.matrix-dendrite.enable = true;
  services.matrix-dendrite.settings.global.server_name = "example.com";
  services.matrix-dendrite.settings.client_api.registration_disabled = false;
  services.matrix-dendrite.settings.global.private_key = ./matrix_key.pem;
}
```

The other change is fine, I don't know why I had issues with envsubst not copying the file before.
