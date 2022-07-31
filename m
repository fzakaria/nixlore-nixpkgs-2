From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The protonvpn-cli reconnect service fails on start
Date: Sun, 31 Jul 2022 21:01:49 +0000
Message-ID: <182071.c1200499626@nixpkgs.nixlore.dev>
In-Reply-To: <182071@nixpkgs.nixlore.dev>
References: <182071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182071#issuecomment-1200499626
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, to confirm it is working for me (running from the most recent commit on nixpkgs repo):
```
> nix-build -A protonvpn-cli
/nix/store/2jl99xz5jmmlj5aq2w8lx1w2pxl1r3g0-protonvpn-cli-3.12.0
> rm ~/.config/systemd/user/protonvpn_reconnect.service # Remove old service
> ./result/bin/protonvpn-cli c
Setting up Proton VPN.
Connecting to Proton VPN on US-FREE#24 with UDP.

Successfully connected to Proton VPN.
> cat ~/.config/systemd/user/protonvpn_reconnect.service

# v3.11.0

[Unit]
Description=Proton VPN Reconnector

[Service]
ExecStart=/nix/store/xyi3lhkrmsd4syvqclzjn6q2h4plbhvi-python3.10-protonvpn-nm-lib-3.11.0/bin/protonvpn_reconnector.py
> systemctl status --user protonvpn_reconnect.service
● protonvpn_reconnect.service - Proton VPN Reconnector
     Loaded: loaded (/home/hamadare/.config/systemd/user/protonvpn_reconnect.service; static)
     Active: active (running) since Sun 2022-07-31 14:57:16 CST; 24s ago
   Main PID: 167103 (python3.10)
      Tasks: 1 (limit: 38442)
     Memory: 12.0M
        CPU: 129ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/protonvpn_reconnect.service
             └─167103 /nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/bin/python3.10 /nix/store/xyi3lhkrmsd4syvqclzjn6q2h4plbhvi-python3.10-protonvpn-nm-lib-3.11.0/lib/python3.10/site-packages/protonvpn_nm_lib/daemon/dbus_daemon_reconnector.py

Jul 31 14:57:16 holuhraun systemd[2137]: Started Proton VPN Reconnector.
```

This could help in verifying if it is working for you.
