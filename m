From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Tue, 18 Jan 2022 23:03:30 +0000
Message-ID: <155207.c1015911252@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1015911252
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about this small change? Just decoupling clamav and freshclam for now.

```
diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index f8521d9fe15..6682a997f8c 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -104,7 +104,6 @@ in
     systemd.services.clamav-daemon = mkIf cfg.daemon.enable {
       description = "ClamAV daemon (clamd)";
       after = optional cfg.updater.enable "clamav-freshclam.service";
-      requires = optional cfg.updater.enable "clamav-freshclam.service";
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ clamdConfigFile ];
 
@@ -133,6 +132,7 @@ in
 
     systemd.services.clamav-freshclam = mkIf cfg.updater.enable {
       description = "ClamAV virus database updater (freshclam)";
+      after = [ "network-online.target" ];
       restartTriggers = [ freshclamConfigFile ];
 
       preStart = ''
```

Result: after fresh boot with wifi+network manager, clamav works and freshclam is waiting next timer to work.
```
solene@t470 ~> systemctl status clamav-daemon.service ;  systemctl status clamav-freshclam.timer ; systemctl status clamav-freshclam.service
● clamav-daemon.service - ClamAV daemon (clamd)
     Loaded: loaded (/etc/systemd/system/clamav-daemon.service; enabled; vendor preset: enabled)
     Active: active (running) since Tue 2022-01-18 23:52:54 CET; 6min ago
    Process: 984 ExecStartPre=/nix/store/zj69gd05ib2n7j9lxs2j8c6zhcnnrhwn-unit-script-clamav-daemon-pre-start/bin/clamav-daemon-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 999 (clamd)
         IP: 0B in, 0B out
         IO: 673.8M read, 0B written
      Tasks: 2 (limit: 9363)
     Memory: 1.4G
        CPU: 19.069s
     CGroup: /system.slice/clamav-daemon.service
             └─999 /nix/store/m1vp0l2hxg04h1p2czqfdzgq7gsbajdq-clamav-0.103.5/bin/clamd

janv. 18 23:53:15 t470 clamd[999]: Portable Executable support enabled.
janv. 18 23:53:15 t470 clamd[999]: ELF support enabled.
janv. 18 23:53:15 t470 clamd[999]: Mail files support enabled.
janv. 18 23:53:15 t470 clamd[999]: OLE2 support enabled.
janv. 18 23:53:15 t470 clamd[999]: PDF support enabled.
janv. 18 23:53:15 t470 clamd[999]: SWF support enabled.
janv. 18 23:53:15 t470 clamd[999]: HTML support enabled.
janv. 18 23:53:15 t470 clamd[999]: XMLDOCS support enabled.
janv. 18 23:53:15 t470 clamd[999]: HWP3 support enabled.
janv. 18 23:53:15 t470 clamd[999]: Self checking every 600 seconds.

● clamav-freshclam.timer - Timer for ClamAV virus database updater (freshclam)
     Loaded: loaded (/etc/systemd/system/clamav-freshclam.timer; enabled; vendor preset: enabled)
     Active: active (waiting) since Tue 2022-01-18 23:52:54 CET; 6min ago
    Trigger: Wed 2022-01-19 00:00:00 CET; 16s left
   Triggers: ● clamav-freshclam.service

janv. 18 23:52:54 t470 systemd[1]: Started Timer for ClamAV virus database updater (freshclam).
○ clamav-freshclam.service - ClamAV virus database updater (freshclam)
     Loaded: loaded (/etc/systemd/system/clamav-freshclam.service; linked; vendor preset: enabled)
     Active: inactive (dead)
TriggeredBy: ● clamav-freshclam.timer
```

After the freshclam timer, it starts succesfully and doesn't interfere with clamav-daemon
```
solene@t470 ~ [3]> systemctl status clamav-daemon.service ;  systemctl status clamav-freshclam.timer ; systemctl status clamav-freshclam.service
● clamav-daemon.service - ClamAV daemon (clamd)
     Loaded: loaded (/etc/systemd/system/clamav-daemon.service; enabled; vendor preset: enabled)
     Active: active (running) since Tue 2022-01-18 23:52:54 CET; 7min ago
    Process: 984 ExecStartPre=/nix/store/zj69gd05ib2n7j9lxs2j8c6zhcnnrhwn-unit-script-clamav-daemon-pre-start/bin/clamav-daemon-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 999 (clamd)
         IP: 0B in, 0B out
         IO: 673.8M read, 0B written
      Tasks: 2 (limit: 9363)
     Memory: 1.4G
        CPU: 19.069s
     CGroup: /system.slice/clamav-daemon.service
             └─999 /nix/store/m1vp0l2hxg04h1p2czqfdzgq7gsbajdq-clamav-0.103.5/bin/clamd

janv. 18 23:53:15 t470 clamd[999]: Portable Executable support enabled.
janv. 18 23:53:15 t470 clamd[999]: ELF support enabled.
janv. 18 23:53:15 t470 clamd[999]: Mail files support enabled.
janv. 18 23:53:15 t470 clamd[999]: OLE2 support enabled.
janv. 18 23:53:15 t470 clamd[999]: PDF support enabled.
janv. 18 23:53:15 t470 clamd[999]: SWF support enabled.
janv. 18 23:53:15 t470 clamd[999]: HTML support enabled.
janv. 18 23:53:15 t470 clamd[999]: XMLDOCS support enabled.
janv. 18 23:53:15 t470 clamd[999]: HWP3 support enabled.
janv. 18 23:53:15 t470 clamd[999]: Self checking every 600 seconds.
● clamav-freshclam.timer - Timer for ClamAV virus database updater (freshclam)
     Loaded: loaded (/etc/systemd/system/clamav-freshclam.timer; enabled; vendor preset: enabled)
     Active: active (running) since Tue 2022-01-18 23:52:54 CET; 7min ago
    Trigger: n/a
   Triggers: ● clamav-freshclam.service

janv. 18 23:52:54 t470 systemd[1]: Started Timer for ClamAV virus database updater (freshclam).
● clamav-freshclam.service - ClamAV virus database updater (freshclam)
     Loaded: loaded (/etc/systemd/system/clamav-freshclam.service; linked; vendor preset: enabled)
     Active: activating (start) since Wed 2022-01-19 00:00:00 CET; 2s ago
TriggeredBy: ● clamav-freshclam.timer
    Process: 5840 ExecStartPre=/nix/store/fi10zgpfgb0f8j5xhdavrj2jcr9v05wk-unit-script-clamav-freshclam-pre-start/bin/clamav-freshclam-pre-start (code=exited, status=0/SUCCESS)
   Main PID: 5843 (freshclam)
         IP: 38.6K in, 3.7K out
         IO: 44.8M read, 314.7M written
      Tasks: 2 (limit: 9363)
     Memory: 348.8M
        CPU: 910ms
     CGroup: /system.slice/clamav-freshclam.service
             ├─5843 /nix/store/m1vp0l2hxg04h1p2czqfdzgq7gsbajdq-clamav-0.103.5/bin/freshclam
             └─5849 /nix/store/m1vp0l2hxg04h1p2czqfdzgq7gsbajdq-clamav-0.103.5/bin/freshclam

janv. 19 00:00:00 t470 systemd[1]: Starting ClamAV virus database updater (freshclam)...
janv. 19 00:00:00 t470 freshclam[5843]: ClamAV update process started at Wed Jan 19 00:00:00 2022
janv. 19 00:00:01 t470 freshclam[5843]: daily database available for update (local version: 26424, remote version: 26426)
janv. 19 00:00:03 t470 freshclam[5843]: Testing database: '/var/lib/clamav/tmp.82a60d4e5f/clamav-e2082ddbbfad3fa55a224bda866639ec.tmp-daily.cld' ...
```
