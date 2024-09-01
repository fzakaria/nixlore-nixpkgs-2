From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.wireguard options
Date: Sun, 01 Sep 2024 21:05:05 +0000
Message-ID: <141632.c2323496761@nixpkgs.nixlore.dev>
In-Reply-To: <141632@nixpkgs.nixlore.dev>
References: <141632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141632#issuecomment-2323496761
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following setup allows for remote LUKS decryption over WireGuard. It should act as a good starting point

    # Wireguard Remote LUKS Unlock ------------------------------------------------------------------------------------------------------------------
    boot.initrd = {
        network = {
            ssh = { # Enables SSH in the initrd for remote LUKS unlocking
                enable = true;
                authorizedKeys = ["<Authorized SSH Keys for Remote Login and Decryption>"];
                hostKeys = ["<SSH Host Key>"];
            };
        };
        systemd = {
            enable = true;
            contents = { # Make the private key accessible in the systemd initrd
                "/wireguard-initrd-key".source = /wireguard-initrd-privatekey;
            };
            # Upon SSH login, call the LUKS unlock function
            users.root.shell = "/bin/systemd-tty-ask-password-agent";
            network = { # Enable systemd networking in the initrd
                enable = true;
                netdevs."255-wg255" = { # Create the wireguard network device
                    netdevConfig = {
                        Kind = "wireguard";
                        Name = "wg255";
                        MTUBytes = "1300";
                    };
                    wireguardConfig = {
                        PrivateKeyFile = "/wireguard-initrd-key";
                        ListenPort = 44444;
                    };
                    wireguardPeers = [
                        {
                            # Laptop
                            wireguardPeerConfig = {
                                PublicKey = "<Public Key of Peer>";
                                AllowedIPs = ["<IP Address of Peer>"];
                            };
                        }
                    ];
                };
                networks = {  # Setup the Ethernet Network
                    "255-lan" = {
                        matchConfig.Name = "enp2s0f1";
                        address = [ "192.168.0.2/24"];
                        routes = [{ routeConfig.Gateway = "192.168.0.1"; }];
                        linkConfig.RequiredForOnline = "routable";
                    };
                    "255-wireguard" = { # Setup the Wireguard Network
                        matchConfig.Name = "wg255";
                        address = ["10.100.100.254/24"];
                    };
                };

            };
        };
    };
