From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing with fixed key sets wrong permissions on key file
Date: Sat, 17 May 2025 17:13:02 +0000
Message-ID: <244059.c2888498306@nixpkgs.nixlore.dev>
In-Reply-To: <244059@nixpkgs.nixlore.dev>
References: <244059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244059#issuecomment-2888498306
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that i am running into the same issue. Whenever i specify `key` and `cert` syncthing crashes. For some reason the syncthing-copy-keys script is installing the files with read-only (400) permissions. Wasn't this fixed to install with permission 600? The file paths are supplied with sops-nix - my config:
```nix
sops.secrets."syncthing/certpem" = {
  owner = config.services.syncthing.user;
  group = config.services.syncthing.group;
};

sops.secrets."syncthing/keypem" = {
  owner = config.services.syncthing.user;
  group = config.services.syncthing.group;
};
services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    guiAddress = "127.0.0.1:${toString guiPort}";
    overrideDevices = true;
    overrideFolders = true;
    cert = config.sops.secrets."syncthing/certpem".path;
    key = config.sops.secrets."syncthing/keypem".path;
}
```

The output of `cat /nix/store/b9idb3ww2prr3qyjw75nxwbxx7z82wkd-syncthing-copy-keys` outputs:
```sh
#! /nix/store/1q9lw4r2mbap8rsr8cja46nap6wvrw2p-bash-interactive-5.2p37/bin/bash
install -dm700 -o syncthing -g syncthing /var/lib/syncthing/.config/syncthing
install -Dm400 -o syncthing -g syncthing /run/secrets/syncthing/certpem /var/lib/syncthing/.config/syncthing/cert.pem

install -Dm400 -o syncthing -g syncthing /run/secrets/syncthing/keypem /var/lib/syncthing/.config/syncthing/key.pe
```

My `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-zen1, NixOS, 25.05 (Warbler), 25.05.20250515.e06158e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source
```

EDIT: It seems the commit https://github.com/wuyoli/nixpkgs/commit/0d84cd4cf461d909e280ad7703bc64fd7728e191 was never merged with nixpkgs?
