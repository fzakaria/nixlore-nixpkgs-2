From: "richousrick" <richousrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invalid nftables configuration flushes rulesets.
Date: Tue, 20 Dec 2022 23:32:39 +0000
Message-ID: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058
X-GitHub-Login: richousrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nftables.service's Exec stop runs `nft flush ruleset`: https://github.com/NixOS/nixpkgs/blob/0938d73bb143f4ae037143572f11f4338c7b2d1c/nixos/modules/services/networking/nftables.nix#L126

Therefore, any problems in the firewall configuration when the service starts (or if it crashes) leads to the rules being cleared, and you having no firewall.
This is additionally problematic when using a rulsetFile as it seems to only apply on system restart; whos behaviour goes against the documentation. https://github.com/NixOS/nixpkgs/blob/0938d73bb143f4ae037143572f11f4338c7b2d1c/nixos/modules/services/networking/nftables.nix#L81


### Steps To Reproduce
1. Enable nftables with a rulset file e.g. 
``` Nix
  networking.nftables = {
    enable = true;
    rulesetFile = builtins.toString ./netfilter;
  };
```
Where ./netfilter is a file with nftables rules in the same directory as the nix file this is written in.
e.g.
```
table ip firewall {
  chain output {
    type filter hook output priority -1; policy drop;
    oifname lo accept
  }
}
```

2. Configure the ruleset file properly and apply the changes
3. Restart and you have a valid firewall
4. Modify the ruleset file to have a problem, e.g. add `add chain ip this_table_does_not_exist somechain`
5. Apply the changes, check that they have not been applied with `nft list ruleset`
6. Restart, and see that you have no firewall.

### Expected behavior
Rules are not cleared if the service fails.

Not sure what the proper strategy is regarding the firewall silently dying in the background; possibly some recovery mechanism to attempt to rollback to a previous successful configuration.
Personally I setup a network-manager hook that requires the service to exist before any network interface can go online.

### Additional context
I'm not that versed in network administration, so if this is intended behaviour please close this ticket, but it seemed surprising to me.

Personally I resolved this (mostly) for myself but I thought I would mention it just incase it affects anyone else.
To fix it for myself I overwrote the shutdown hook to prevent rules being deleted:
 ``` Nix
systemd.user.services.nftables.serviceConfig.ExecStop = lib.mkForce "";
```
And added a network-manager hook to require the nftables service to be running before interfaces can come online:
```Nix 
  environment.systemPackages = with pkgs; [ networkmanager ];
  networking.networkmanager = {
    enable = true;
    dispatcherScripts = [ {
      # Prevent interface up if no firewall
      source = pkgs.writeText "assertFirewallForNIfUp" ''
        if ! $(systemctl is-active nftables --quiet service); then
          ip link set $1 down
        fi
        '';
        type = "pre-up";
    }];
  };
```

### Notify maintainers
@Izorkin 
@ajs124 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81, NixOS, 22.11 (Raccoon), 22.11.740.7a6a010c3a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207058
