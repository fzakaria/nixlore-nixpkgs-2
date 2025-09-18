From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.wireguard options
Date: Thu, 18 Sep 2025 10:31:21 +0000
Message-ID: <141632.c3306714537@nixpkgs.nixlore.dev>
In-Reply-To: <141632@nixpkgs.nixlore.dev>
References: <141632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141632#issuecomment-3306714537
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An updated solution ive found was to configure all of the networking in the main systemd-networkd environment then simply use the exact same settings for the initrd network. Systemd-Networkd will then use the same devices and interface in both environments without conflicting with each other.

The key is to use `boot.initrd.systemd.network = config.systemd.network;`

Here's the abridged config for my backup server
```nix
{
    config,
    inputs,
    ...
}:
{
    networking = {
        # Use Systemd-Networkd
        useNetworkd = true;

        # Sets the Wireguard interface as trusted in the firewall
        firewall.trustedInterfaces = [ "wg0" ];
    };

    # Loads the Wireguard private key from SOPS and sets the permissions to systemd-networkd
    sops.secrets.wireguard_private_key = {
        sopsFile = "${inputs.self}/secrets/1-backup-server.yaml";
        owner = "systemd-network";
        group = "systemd-network";
    };

    boot.initrd = {
        # Needed for wireguard in initrd for remote unlocking
        availableKernelModules = [ "wireguard" ];

        # Sops doesn't work in initrd so we use boot.initrd.secrets
        secrets."${config.sops.secrets.wireguard_private_key.path}" =
            config.sops.secrets.wireguard_private_key.path;

        systemd = {
            # The Wireguard privatekey must be owned by systemd-network to be used.
            services = {
                fix_wireguard_key_perms = {
                    description = "Set permissions for wireguard private key";
                    wantedBy = [ "initrd.target" ];
                    after = [ "initrd-nixos-copy-secrets.service" ];
                    before = [ "systemd-networkd.service" ];
                    unitConfig.DefaultDependencies = "no";
                    serviceConfig.Type = "oneshot";
                    script = ''chown systemd-network:systemd-network "${config.sops.secrets.wireguard_private_key.path}" '';
                };
            };

            # Sets up systemd-networkd in initrd using the same configuration from the booted system's network stack
            network = config.systemd.network;
        };
    };

    systemd = {
        network = {
            enable = true;
            netdevs."wg0" = {
                netdevConfig = {
                    Kind = "wireguard";
                    Name = "wg0";
                };
                wireguardConfig = {
                    PrivateKeyFile = config.sops.secrets.wireguard_private_key.path;
                    ListenPort = 51820;
                };
                wireguardPeers = [
                    {
                        # Server
                        PublicKey = "<Wireguard Peer Public Key>";
                        AllowedIPs = [ "10.100.100.0/24" ];
                        Endpoint = "<Peer Endpoint IP:Port>";
                        PersistentKeepalive = 25;
                    }
                ];
            };
            networks = {
                # My ethernet interface
                "end0" = {
                    matchConfig.Name = "end0";
                    networkConfig.DHCP = "ipv4";
                    linkConfig.RequiredForOnline = "routable";
                };
                "wg0" = {
                    matchConfig.Name = "wg0";
                    address = [ "10.100.100.5/24" ];
                    dns = [ "10.100.100.1" ];
                };
            };
        };
    };
}

```
