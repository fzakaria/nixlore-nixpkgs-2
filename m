From: "ewwhash" <ewwhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp isn't working
Date: Sat, 28 Jan 2023 15:47:06 +0000
Message-ID: <213177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213177
X-GitHub-Login: ewwhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
cloudflare-warp client is not working, neither wgcf is. It works in docker vm, so it's clearly a problem with managing DNS/nixos-fw. 
filestat /etc/resolv.conf is not changed at all, but on other distros it does. 
CloudflareWarp adapter isn't exist, and warp-svc says that network is unreachable. However, the RUST_BACKTRACE=debug hasn't enough information to properly identify the problem
ip route is still points to default gateway
iptables -vnL has 0.0.0.0/0 in every chain, but in other distros it creates firewall rules 

### Steps To Reproduce
Steps to reproduce the behavior:

1. /etc/nixos/configuration.nix
networking.nameservers = [ "1.1.1.1" "1.1.0.1" ];
services.resolved.enable = false;
networking.networkmanager.dns = "none";
environment.systemPackages = with pkgs; [cloudflare-warp nft]
2. sudo warp-svc && warp-cli register && warp-cli connect
3. warp-svc points that network is unreachable 

### Expected behavior
warp-svc should change the DNS and ip route, CloudflareWarp tun adapter should exist,

### Notify maintainers
@WolfangAukang

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.88, NixOS, 23.05 (Stoat), 23.05pre444846.d7705c01ef0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(chebuya): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213177
