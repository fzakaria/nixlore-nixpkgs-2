From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNUnet service doesn't work
Date: Wed, 11 Aug 2021 18:24:31 +0000
Message-ID: <133529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133529
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After enabling the GNUnet service with `services.gnunet.enable = true;`, it prints a lot of errors at startup:
```
Aug 11 17:54:58 nixos gnunet-service-arm[15492]: Aug 11 17:54:58-360075 gns-15492 ERROR Configuration specifies invalid value for option `.pin' in section `gns': Pr>
Aug 11 17:54:58 nixos systemd[1]: Started GNUnet.
Aug 11 17:54:58 nixos gnunet-service-arm[15520]: Aug 11 17:54:58-369385 vpn-15520 ERROR `/nix/store/k8lq1hxqiyf2slnxj6mnw3hkym5vyd0r-gnunet-0.14.1/lib//gnunet/libex>
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376256 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376303 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376332 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376358 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
Aug 11 17:54:58 nixos gnunet-service-arm[15517]: Aug 11 17:54:58-376330 transport-tcp-15517 WARNING Unexpected address length: 24 bytes
Aug 11 17:54:58 nixos gnunet-service-arm[15517]: Aug 11 17:54:58-376366 transport-15517 ERROR Assertion failed at gnunet-service-transport_validation.c:902.
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376380 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
Aug 11 17:54:58 nixos gnunet-service-arm[15517]: Aug 11 17:54:58-376383 transport-15517 ERROR Address with 24 bytes for plugin tcp and peer DSTJ is malformed
Aug 11 17:54:58 nixos gnunet-service-arm[15517]: Aug 11 17:54:58-376390 transport-tcp-15517 WARNING Unexpected address length: 12 bytes
Aug 11 17:54:58 nixos gnunet-service-arm[15517]: Aug 11 17:54:58-376404 transport-15517 ERROR Assertion failed at gnunet-service-transport_validation.c:902.
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376405 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
Aug 11 17:54:58 nixos gnunet-service-arm[15517]: Aug 11 17:54:58-376409 transport-15517 ERROR Address with 12 bytes for plugin tcp and peer DSTJ is malformed
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376428 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
Aug 11 17:54:58 nixos gnunet-service-arm[15510]: Aug 11 17:54:58-376451 ats-15510 ERROR Assertion failed at plugin_ats_proportional.c:290.
```
Additionally, attempting to stop the deamon with `gnunet-arm -e` reveals that it is apparently not even running: 
```
Aug 11 20:21:58-538831 gnunet-arm-19435 WARNING GNUnet not running, cannot stop the peer
```


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.11.20210610.432fc2d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05pre279456.04a2b269d89, release-20.09.tar.gz-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133529
