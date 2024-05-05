From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdhomerun_config cannot see HDHR-US (libhdhomerun)
Date: Sun, 05 May 2024 05:00:26 +0000
Message-ID: <223177.c2094631222@nixpkgs.nixlore.dev>
In-Reply-To: <223177@nixpkgs.nixlore.dev>
References: <223177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223177#issuecomment-2094631222
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've figured out the problem... 
![image](https://github.com/NixOS/nixpkgs/assets/4991612/4ebd4180-55c3-432c-b887-88919ab09586)

Wireshark shows the UDP broadcast originates from a random port (i.e. `57656`) destined for `65001` on the tuner, the response is sent to back from the tuner (`65001`) to port libhdhomerun broadcast from (`57656`), which  is then dropped by the nixos firewall because the port is not a valid destination.

This means the documentation included in the nix for libhdhomerun is misleading:
https://github.com/NixOS/nixpkgs/blob/3c7aa07f180ea32026c7c708fcfee6a2448f773a/pkgs/development/libraries/libhdhomerun/default.nix#L5

Rather the user must allow traffic be accepted from the UDP **source** port `65001` like this:
```
[deftdawg@maxsun:~]$ hdhomerun_config discover
no devices found

[deftdawg@maxsun:~]$ sudo iptables -I nixos-fw -p udp --sport 65001 -j nixos-fw-accept

[deftdawg@maxsun:~]$ hdhomerun_config discover
hdhomerun device 10142C7C found at 10.0.0.11
```

Will test if this is effective in `/etc/nixos/configuration.nix`:
```nix
  networking.firewall.extraCommands = "iptables -I nixos-fw -p udp --sport 65001 -j nixos-fw-accept"; # libhdhomerun
```
**UPDATE**: After a reboot, I can confirm the above configuration.nix firewall.extraCommands does resolve the problem.

@sielicki
