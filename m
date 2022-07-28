From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mullvad VPN 2022-02 RPC Errors
Date: Thu, 28 Jul 2022 12:26:32 +0000
Message-ID: <183295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183295
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The update from 2022-01 to 2022-02 with PR #180180 seems to have broken Mullvad VPN on my machine.

A VPN connection be established, but I am getting strange RPC errors:

```
λ mullvad relay get
RPC failed: Internal: failed to decode Protobuf message: Settings.relay_settings: invalid wire type value: 6
````

Status is reported as connected:
```
λ mullvad status
Connected to at8-wireguard in Vienna, Austria
```

The GUI is stuck at "Connecting to Mullvad system service...", as can be seen in the screenshot below.

### Screenshots
![image](https://user-images.githubusercontent.com/39650930/181503337-8b77d739-a344-4a09-be83-0218b23b6606.png)

### Additional context

The daemon seems to be running without an issue and I seem to be connected
```
λ sudo systemctl status mullvad-daemon.service                                                          ~/dev/nixpkgs master
● mullvad-daemon.service - Mullvad VPN daemon
     Loaded: loaded (/etc/systemd/system/mullvad-daemon.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2022-07-28 14:13:05 CEST; 17s ago
```

Restarting the service did not fix the issue.

2022-01 works fine

### Notify maintainers
Maintainers: @cole-h @Br1ght0ne @ymarkus @flexagoon 
PR opened by: @kilianar

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.05 (Quokka), 22.05.20220727.d9536b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(...): `"home-manager-21.11.tar.gz, unstable"`
 - nixpkgs: `/nix/store/v039w5dpnfqy2qvqq04a489s8zqvr4di-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183295
