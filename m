From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nixos-generate-config: add networkmanager to template
Date: Fri, 19 Nov 2021 20:44:24 +0000
Message-ID: <146642.c974454531@nixpkgs.nixlore.dev>
In-Reply-To: <146642@nixpkgs.nixlore.dev>
References: <146642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146642#issuecomment-974454531
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rm -rf config1 && nix build --expr 'with import ./. {}; (nixos { }).nixos-generate-config' --impure && ./result/bin/nixos-generate-config --dir config1
writing config1/hardware-configuration.nix...
writing config1/configuration.nix...
Username without spaces. Leave empty to skip: user1
Password:
For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.
```

```
  users.users.user1 = {
    initialHashedPassword = "$6$sHK4JD8qVRLhXfW$bwymSTga2dwDYt3qF6XQ9vSz3Lq0UaX/L12Seobub3/5DW64k3sFyMFFuL37Dm9Su.EsEGwp6G25ynKDnHfHd1";
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  };
```

```
rm -rf config1 && nix build --expr 'with import ./. {}; (nixos { }).nixos-generate-config' --impure && ./result/bin/nixos-generate-config --dir config1 --uninteractive
writing config1/hardware-configuration.nix...
writing config1/configuration.nix...
For more hardware-specific settings, see https://github.com/NixOS/nixos-hardware.
```
