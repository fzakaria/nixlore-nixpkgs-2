From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems with tailscale and MagicDNS
Date: Sat, 05 Aug 2023 19:18:06 +0000
Message-ID: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a self-hosted instance of headscale and with client nodes, all on NixOS. They work fine, but for some reason I can't get MagicDNS to work at all. I found [this discussion on the tailscale forum](https://forum.tailscale.com/t/magicdns-nixos/412) that mentioned adding the tailscale route to `networking.search`, but that still does nothing.

I've tried:

```NIX
networking.search = [ "headscale.elnu.com" ];
```

I'm not sure if this is a bug or not, but a part of the issue may potentially be that my server URL is `headscale.elnu.com` and my DNS base domain is simply `elnu.com`?

Either way, when I run `tailscale status`, it outputs the following at the bottom:

```
# Health check:
#     - dns-os: exit status 1
#     - dns: exit status 1
```

My configuration for headscale is [here](https://git.elnu.com/ElnuDev/nix-config/src/commit/77ac1db6980902ce57ae5ec80d12337d3eebc5b6/hosts/elnudrop/modules/headscale.nix) and my configuration for the tailcale client is [here](https://git.elnu.com/ElnuDev/nix-config/src/commit/77ac1db6980902ce57ae5ec80d12337d3eebc5b6/hosts/elnudrop/modules/tailscale.nix).

Sorry for making an issue about this, but I'm honestly just not sure where else to ask because of this issue being an intersection between tailscale/headscale and NixOS.

Thanks in advance! 

### Notify maintainers

@danderson @martinbaillie @twitchyliquid64 @06kellyjac

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[elnu@elnu:~/nix-config]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.11 (Tapir), 23.11.20230801.9e1960b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247377
