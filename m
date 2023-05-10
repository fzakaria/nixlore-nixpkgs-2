From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager + fortisslvpn can no longer connect after update
Date: Wed, 10 May 2023 09:17:40 +0000
Message-ID: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After recent updates (I'm not sure which component is here to blame exactly, NM, pppd or the plugin) it can no longer connect to VPN. I can still connect fine when going back to generation made few days ago. I'll reboot to older generation to get versions of those components and post that in comments later.

### Steps To Reproduce
Steps to reproduce the behavior:
1.Create Forti SSL VPN connection in NetworkManager
2. Try to connect

### Expected behavior
Established connection

### Screenshots
N/A

### Additional context
Output from `journalctl -b -u NetworkManager`
```
maj 10 11:03:47 BigPC NetworkManager[3895]: INFO:   Connected to gateway.
maj 10 11:03:47 BigPC NetworkManager[3895]: INFO:   Authenticated.
maj 10 11:03:47 BigPC NetworkManager[3895]: INFO:   Remote gateway has allocated a VPN.
maj 10 11:03:47 BigPC pppd[3896]: Plugin /nix/store/brlk8rk7wj8h7jyaxkf1zx8nklx161by-NetworkManager-fortisslvpn-gnome-1.4.0/lib/pppd/2.5.0/nm-fortisslvpn-pppd-plugin.so loaded.
maj 10 11:03:47 BigPC NetworkManager[3896]: Plugin /nix/store/brlk8rk7wj8h7jyaxkf1zx8nklx161by-NetworkManager-fortisslvpn-gnome-1.4.0/lib/pppd/2.5.0/nm-fortisslvpn-pppd-plugin.so loaded.
maj 10 11:03:47 BigPC pppd[3896]: pppd 2.5.0 started by root, uid 0
maj 10 11:03:47 BigPC pppd[3896]: Using interface ppp0
maj 10 11:03:47 BigPC NetworkManager[3896]: Using interface ppp0
maj 10 11:03:47 BigPC NetworkManager[3896]: Connect: ppp0 <--> /dev/pts/0
maj 10 11:03:47 BigPC pppd[3896]: Connect: ppp0 <--> /dev/pts/0
maj 10 11:03:47 BigPC NetworkManager[3896]: {/tmp/.CJZA41} {/tmp}
maj 10 11:03:47 BigPC NetworkManager[3896]: {/tmp/.CJZA41} {.CJZA41}
maj 10 11:03:47 BigPC NetworkManager[3895]: INFO:   Got addresses: [OBFUSCATED]
maj 10 11:03:47 BigPC NetworkManager[3895]: INFO:   Negotiation complete.
maj 10 11:03:49 BigPC NetworkManager[3895]: INFO:   Negotiation complete.
maj 10 11:03:49 BigPC NetworkManager[3896]: Peer refused to agree to his IP address
maj 10 11:03:49 BigPC NetworkManager[3896]: Connect time 0.1 minutes.
maj 10 11:03:49 BigPC NetworkManager[3896]: Sent 1101 bytes, received 1081 bytes.
maj 10 11:03:49 BigPC pppd[3896]: Peer refused to agree to his IP address
maj 10 11:03:49 BigPC pppd[3896]: Connect time 0.1 minutes.
maj 10 11:03:49 BigPC pppd[3896]: Sent 1101 bytes, received 1081 bytes.
maj 10 11:04:47 BigPC NetworkManager[3895]: ERROR:  Timed out waiting for the ppp interface to be UP.
maj 10 11:04:47 BigPC NetworkManager[3895]: INFO:   Cancelling threads...
maj 10 11:04:47 BigPC NetworkManager[3895]: INFO:   Cleanup, joining threads...
maj 10 11:04:47 BigPC pppd[3896]: Hangup (SIGHUP)
maj 10 11:04:47 BigPC NetworkManager[3896]: Hangup (SIGHUP)
maj 10 11:04:47 BigPC NetworkManager[3896]: Modem hangup
maj 10 11:04:47 BigPC pppd[3896]: Modem hangup
maj 10 11:04:47 BigPC NetworkManager[3896]: Connection terminated.
```
### Notify maintainers
@jtojnar @vcunat @maxeaubrey

### Metadata
```console
-> % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05.20230509.9524f57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(dominik): `""`
 - channels(dkl): `"nixpkgs"`
 - nixpkgs: `/home/dkl/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231038
