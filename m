From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Containers creates Firewall on Host machine
Date: Sun, 08 Jan 2023 10:32:55 +0000
Message-ID: <209664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209664
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to the NixOS manual

> By default, declarative containers share the network namespace of the host, meaning that they can listen on (privileged) ports. However, they cannot change the network configuration.

But on my host system I have firewall disabled. If I don't specifically disable firewall in the container, then it will create a firewall on the host.

(I'm new, and I don't understand network namespaces. I was recommended to file a bug report from the Matrix help channel. I also apologize in advance if this has already been reported, as I couldn't find this issue with a search)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a host machine with firewall disabled.
2. Import this into the configuration.nix
```
{ lib, config, pkgs, ... }:

{
  containers.test = {
    autoStart = true;
    enableTun = true;
    config = { config, pkgs, ... }: {
      system.stateVersion = "22.11";
#      networking.firewall.enable = false; # Enabled creates host firewall
      environment.systemPackages = with pkgs; [];
    };
  };
}
```


### Expected behavior
A firewall created within the container. Host network remain untouched.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 22.11 (Raccoon), 22.11.1421.e9ade2c8240`
 - multi-user?: `yes`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209664
