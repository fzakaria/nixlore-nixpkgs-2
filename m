From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtime: Failed to start GeoClue2 Client
Date: Sat, 21 May 2022 20:44:26 +0000
Message-ID: <130555.c1133765883@nixpkgs.nixlore.dev>
In-Reply-To: <130555@nixpkgs.nixlore.dev>
References: <130555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130555#issuecomment-1133765883
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf @chreekat  Can you describe a little bit more why you think it's working?

localtime server seems to be started:
```
 ✘ asbachb@nixos-t14s  ~  systemctl status localtime.service
● localtime.service - Timezone Updater Daemon
     Loaded: loaded (/etc/systemd/system/localtime.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/l651pj6pd12n5p794f1g25g1h5d3cahl-system-units/localtime.service.d
             └─overrides.conf
     Active: active (running) since Sat 2022-05-21 22:37:00 CEST; 6min ago
   Main PID: 24237 (localtimed)
         IP: 0B in, 0B out
         IO: 96.0K read, 0B written
      Tasks: 9 (limit: 37555)
     Memory: 2.7M
        CPU: 44ms
     CGroup: /system.slice/localtime.service
             ├─24237 /nix/store/jixxg7b8pblyh60g7h9p4r3xvg440msz-localtime-unstable-2021-11-23/bin/localtimed
             └─24265 /nix/store/dy4xyn694jlvxw70ifpz9acp35nqkp1i-geoclue-2.5.7/libexec/geoclue-2.0/demos/agent

May 21 22:37:00 nixos-t14s systemd[1]: Started Timezone Updater Daemon.
``` 

But it seems to do nothing as geoclue seems to be broken:
```
 ✘ asbachb@nixos-t14s  ~  journalctl -u geoclue
May 21 22:37:00 nixos-t14s systemd[1]: Starting Location Lookup Service...
May 21 22:37:01 nixos-t14s .geoclue-wrappe[24245]: Failed to connect to avahi service: Daemon not running
May 21 22:37:01 nixos-t14s systemd[1]: Started Location Lookup Service.
May 21 22:38:11 nixos-t14s .geoclue-wrappe[24245]: g_object_unref: assertion 'old_ref > 0' failed
May 21 22:38:11 nixos-t14s .geoclue-wrappe[24245]: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
May 21 22:38:33 nixos-t14s systemd[1]: geoclue.service: Main process exited, code=dumped, status=11/SEGV
May 21 22:38:33 nixos-t14s systemd[1]: geoclue.service: Failed with result 'core-dump'.
```

nixos-unstable
