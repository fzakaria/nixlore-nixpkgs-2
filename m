From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Mon, 09 Aug 2021 09:04:23 +0000
Message-ID: <131118.c895061924@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-895061924
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable syncoid is able to send only one snapshot per run: 
```
Aug 07 02:00:00 myhost systemd[1]: Starting Syncoid ZFS synchronization from rpool/safe to zfs@backuphost:bpool/backup/myhost/safe...
Aug 07 02:00:00 myhost systemd[1]: Started Syncoid ZFS synchronization from rpool/safe to zfs@backuphost:bpool/backup/myhost/safe.
Aug 07 02:00:00 myhost syncoid[3207057]: Warning: Permanently added 'backuphost' (ED25519) to the list of known hosts.
Aug 07 02:00:03 myhost syncoid[3207049]: NEWEST SNAPSHOT: autosnap_2021-08-06_21:00:00_daily
Aug 07 02:00:04 myhost syncoid[3207049]: Sending incremental rpool/safe@autosnap_2021-08-05_21:00:00_daily ... autosnap_2021-08-06_21:00:00_daily (~ 693.2 MB):
Aug 07 02:00:44 myhost syncoid[3207049]: CRITICAL ERROR:  zfs send -w -R  -I 'rpool/safe'@'autosnap_2021-08-05_21:00:00_daily' 'rpool/safe'@'autosnap_2021-08-06_21:00:00_daily' | pv -p -t -e -r -b -s 726925136 | lzop  | mbuffer  -q -s 128k -m 16M 2>/dev/null | ssh  -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null  -i /run/secrets/zfs/id_ed25519 -S /tmp/syncoid-zfs@backuphost-1628290800 zfs@backuphost ' mbuffer  -q -s 128k -m 16M 2>/dev/null | lzop -dfc |  zfs receive  -s -F '"'"'bpool/backup/myhost/safe'"'"' 2>&1' failed: 256 at /nix/store/ygx9z7xqky03cvymfsja24xmmf8yd7hy-sanoid-2.1.0/bin/.syncoid-wrapped line 817.
Aug 07 02:00:44 myhost systemd[1]: syncoid-rpool-safe.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 07 02:00:44 myhost systemd[1]: syncoid-rpool-safe.service: Failed with result 'exit-code'.
Aug 07 02:00:44 myhost systemd[1]: syncoid-rpool-safe.service: Consumed 12.627s CPU time, received 9.0M IP traffic, sent 655.8M IP traffic.
Aug 08 02:00:00 myhost systemd[1]: Starting Syncoid ZFS synchronization from rpool/safe to zfs@backuphost:bpool/backup/myhost/safe...
Aug 08 02:00:00 myhost systemd[1]: Started Syncoid ZFS synchronization from rpool/safe to zfs@backuphost:bpool/backup/myhost/safe.
Aug 08 02:00:00 myhost syncoid[3941498]: Warning: Permanently added 'backuphost' (ED25519) to the list of known hosts.
Aug 08 02:00:04 myhost syncoid[3941485]: NEWEST SNAPSHOT: autosnap_2021-08-07_21:00:00_daily
Aug 08 02:00:04 myhost syncoid[3941485]: Sending incremental rpool/safe@autosnap_2021-08-06_21:00:00_daily ... autosnap_2021-08-07_21:00:00_daily (~ 508.3 MB):
Aug 08 02:00:25 myhost syncoid[3941485]: CRITICAL ERROR:  zfs send -w -R  -I 'rpool/safe'@'autosnap_2021-08-06_21:00:00_daily' 'rpool/safe'@'autosnap_2021-08-07_21:00:00_daily' | pv -p -t -e -r -b -s 533040568 | lzop  | mbuffer  -q -s 128k -m 16M 2>/dev/null | ssh  -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null  -i /run/secrets/zfs/id_ed25519 -S /tmp/syncoid-zfs@backuphost-1628377200 zfs@backuphost ' mbuffer  -q -s 128k -m 16M 2>/dev/null | lzop -dfc |  zfs receive  -s -F '"'"'bpool/backup/myhost/safe'"'"' 2>&1' failed: 256 at /nix/store/ygx9z7xqky03cvymfsja24xmmf8yd7hy-sanoid-2.1.0/bin/.syncoid-wrapped line 817.
Aug 08 02:00:25 myhost systemd[1]: syncoid-rpool-safe.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 08 02:00:26 myhost systemd[1]: syncoid-rpool-safe.service: Failed with result 'exit-code'.
Aug 08 02:00:26 myhost systemd[1]: syncoid-rpool-safe.service: Consumed 8.974s CPU time, received 6.3M IP traffic, sent 501.0M IP traffic.
Aug 09 02:00:00 myhost systemd[1]: Starting Syncoid ZFS synchronization from rpool/safe to zfs@backuphost:bpool/backup/myhost/safe...
Aug 09 02:00:00 myhost systemd[1]: Started Syncoid ZFS synchronization from rpool/safe to zfs@backuphost:bpool/backup/myhost/safe.
Aug 09 02:00:00 myhost syncoid[842177]: Warning: Permanently added 'backuphost' (ED25519) to the list of known hosts.
Aug 09 02:00:04 myhost syncoid[842169]: NEWEST SNAPSHOT: autosnap_2021-08-08_21:00:00_daily
Aug 09 02:00:04 myhost syncoid[842169]: Sending incremental rpool/safe@autosnap_2021-08-07_21:00:00_daily ... autosnap_2021-08-08_21:00:00_daily (~ 478.2 MB):
Aug 09 02:00:31 myhost syncoid[842169]: CRITICAL ERROR:  zfs send -w -R  -I 'rpool/safe'@'autosnap_2021-08-07_21:00:00_daily' 'rpool/safe'@'autosnap_2021-08-08_21:00:00_daily' | pv -p -t -e -r -b -s 501397960 | lzop  | mbuffer  -q -s 128k -m 16M 2>/dev/null | ssh  -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null  -i /run/secrets/zfs/id_ed25519 -S /tmp/syncoid-zfs@backuphost-1628463600 zfs@backuphost ' mbuffer  -q -s 128k -m 16M 2>/dev/null | lzop -dfc |  zfs receive  -s -F '"'"'bpool/backup/myhost/safe'"'"' 2>&1' failed: 256 at /nix/store/ygx9z7xqky03cvymfsja24xmmf8yd7hy-sanoid-2.1.0/bin/.syncoid-wrapped line 817.
Aug 09 02:00:31 myhost systemd[1]: syncoid-rpool-safe.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 09 02:00:31 myhost systemd[1]: syncoid-rpool-safe.service: Failed with result 'exit-code'.
Aug 09 02:00:31 myhost systemd[1]: syncoid-rpool-safe.service: Consumed 10.039s CPU time, received 5.9M IP traffic, sent 448.6M IP traffic.
```

Here is my config:
```nix
{
  services.sanoid = {
    enable = true;
    interval = "daily";
    datasets = {
      "rpool/safe" = {
        autosnap = true;
        autoprune = true;
        recursive = true;
        hourly = 0;
        daily = 31;
        monthly = 3;
        yearly = 0;
      };
    };
  };

  services.syncoid = {
    enable = mkDefault true;
    interval = "02:00";
    commonArgs = [
      "--no-sync-snap"
      "--create-bookmark"
    ];
    commands = {
      "rpool/safe" = {
        sshKey = config.age.secrets."zfs/id_ed25519".path;
        extraArgs = [
          "--sshoption=StrictHostKeyChecking=no"
          "--sshoption=UserKnownHostsFile=/dev/null"
        ];
        sendOptions = "-wR";
        target = mkDefault "zfs@backuphost:bpool/backup/${config.networking.hostName}/safe";
      };
    };
  };
}
```

Is there something I'm doing wrong?
