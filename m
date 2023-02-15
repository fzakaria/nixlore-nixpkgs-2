From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbound: stateDir causing problems
Date: Wed, 15 Feb 2023 16:59:50 +0000
Message-ID: <216500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216500
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wanted to setup unbound on a server. I did have this configuration:
```
    services.unbound = {
        enable = true;
        stateDir = "/data/unbound";
        settings = {
            server = {
                verbosity = 0;
                interface = [ "127.0.0.1" ];
                port = 5335;
                do-ip4 = "yes";
                do-udp = "yes";
                do-tcp = "yes";
                do-ip6 = "no";
                prefer-ip6 = "no";
                harden-glue = "yes";
                harden-dnssec-stripped = "yes";
                use-caps-for-id = "no";
                edns-buffer-size = 1232;
                prefetch = "yes";
                num-threads = 1;
                so-rcvbuf = "1m";
                private-address = [ "192.168.0.0/16" "169.254.0.0/16" "172.16.0.0/12" "10.0.0.0/8" "fd00::/8" "fe80::/10" ];
            };
        };
    };
```
I then manually created the `root.key` file using `unbound-anchor` in the `/data/unbound` folder as it did not automagically create one. The `/data/unbound` folder was set to 0777 permissions and the key to 0666.

I checked then the systemd status:
```



[root@vpn:~]# systemctl status unbound
● unbound.service - Unbound recursive Domain Name Server
     Loaded: loaded (/etc/systemd/system/unbound.service; enabled; preset: enabled)
     Active: active (running) since Wed 2023-02-15 14:07:40 CET; 3h 24min ago
    Process: 20075 ExecStartPre=/nix/store/mz9swfjidh97sw5bsjcq495pqzfnlrfc-unit-script-unbound-pre-start/bin/unbound-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 20079 (unbound)
         IP: 2.0K in, 132B out
         IO: 0B read, 0B written
      Tasks: 1 (limit: 38409)
     Memory: 7.9M
        CPU: 100ms
     CGroup: /system.slice/unbound.service
             └─20079 /nix/store/z1q09a0h0i6q6yj0q5vsgwrscqci7rql-unbound-1.17.1/bin/unbound -p -d -c /etc/unbound/unbound.conf

Feb 15 14:07:40 vpn systemd[1]: Starting Unbound recursive Domain Name Server...
Feb 15 14:07:40 vpn unbound-pre-start[20078]: [1676466460] libunbound[20078:0] fatal error: could not open autotrust file for writing, /data/unbound/root.key.20078-0-55c7a4141070: Read-only file system
Feb 15 14:07:40 vpn unbound-pre-start[20075]: Root anchor updated!
Feb 15 14:07:40 vpn unbound[20079]: [1676466460] unbound[20079:0] warning: so-rcvbuf 1048576 was not granted. Got 425984. To fix: start with root permissions(linux) or sysctl bigger net.core.rmem_max(linux) or kern.ipc.maxsockbuf(bsd) v>Feb 15 14:07:40 vpn unbound[20079]: [20079:0] info: start of service (unbound 1.17.1).
Feb 15 14:07:40 vpn systemd[1]: Started Unbound recursive Domain Name Server
```
All looked fine. Port 5335 also opened on the firewall. Basically running PiHole container there that should call unbound for recursive resolution.

### Steps to reproduce

As systemd showed unbound running, I tried to do a query but it errored out:
```
[root@vpn:~]# dig pi-hole.net @127.0.0.1 -p 5335
;; communications error to 127.0.0.1#5335: timed out
;; communications error to 127.0.0.1#5335: connection refused
;; communications error to 127.0.0.1#5335: connection refused

; <<>> DiG 9.18.11 <<>> pi-hole.net @127.0.0.1 -p 5335
;; global options: +cmd
;; no servers could be reached
```
Interestingly I run unbound on another server. On the other server I did not set the `stateDir` as it does not wipe everything that's not explicitely saved (see https://grahamc.com/blog/erase-your-darlings ). I thought I would need the `stateDir` on this setup, as everything gets wiped on reboot that is not explicitely set to save.

After removing the `stateDir` option from the configuration, unbound works as expected. So there are two problem with the `stateDir` option:

1. the `root.key` does not get automagically created
2. lookups don't work

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.92, NixOS, 23.05 (Stoat), 23.05pre452769.aa5d1ca2f21`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216500
