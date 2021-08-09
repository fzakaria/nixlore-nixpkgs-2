From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Mon, 09 Aug 2021 19:00:31 +0000
Message-ID: <131118.c895464010@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-895464010
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fine here:
```
Aug 08 19:15:00 agrajag systemd[1]: Starting Syncoid ZFS synchronization from zroot/home to root@home.elis.nu:zroot/backups/agrajag/zroot/home...
Aug 08 19:15:00 agrajag systemd[1]: Started Syncoid ZFS synchronization from zroot/home to root@home.elis.nu:zroot/backups/agrajag/zroot/home.
Aug 08 19:15:01 agrajag syncoid[118019]: WARN: lzop not available on target ssh:-S /tmp/syncoid-root@home.elis.nu-1628442901 root@home.elis.nu - sync will continue without compression.
Aug 08 19:15:01 agrajag syncoid[118019]: WARN: mbuffer not available on target ssh:-S /tmp/syncoid-root@home.elis.nu-1628442901 root@home.elis.nu - sync will continue without target buffering.
Aug 08 19:15:02 agrajag syncoid[118019]: NEWEST SNAPSHOT: autosnap_2021-08-08_17:15:01_frequently
Aug 08 19:15:02 agrajag syncoid[118019]: Sending incremental zroot/home@autosnap_2021-08-08_16:15:07_frequently ... autosnap_2021-08-08_17:15:01_frequently (~ 76.0 MB):
Aug 08 19:15:11 agrajag systemd[1]: syncoid-zroot-home.service: Succeeded.
Aug 08 19:15:11 agrajag systemd[1]: syncoid-zroot-home.service: Consumed 1.362s CPU time, received 12.0M IP traffic, sent 75.0M IP traffic.
Aug 08 20:15:03 agrajag systemd[1]: Starting Syncoid ZFS synchronization from zroot/home to root@home.elis.nu:zroot/backups/agrajag/zroot/home...
Aug 08 20:15:03 agrajag systemd[1]: Started Syncoid ZFS synchronization from zroot/home to root@home.elis.nu:zroot/backups/agrajag/zroot/home.
Aug 08 20:15:04 agrajag syncoid[179514]: WARN: lzop not available on target ssh:-S /tmp/syncoid-root@home.elis.nu-1628446503 root@home.elis.nu - sync will continue without compression.
Aug 08 20:15:04 agrajag syncoid[179514]: WARN: mbuffer not available on target ssh:-S /tmp/syncoid-root@home.elis.nu-1628446503 root@home.elis.nu - sync will continue without target buffering.
Aug 08 20:15:05 agrajag syncoid[179514]: NEWEST SNAPSHOT: autosnap_2021-08-08_18:15:03_frequently
Aug 08 20:15:05 agrajag syncoid[179514]: Sending incremental zroot/home@autosnap_2021-08-08_17:15:01_frequently ... autosnap_2021-08-08_18:15:03_frequently (~ 273.3 MB):
Aug 08 20:15:34 agrajag systemd[1]: syncoid-zroot-home.service: Succeeded.
Aug 08 20:15:34 agrajag systemd[1]: syncoid-zroot-home.service: Consumed 3.661s CPU time, received 41.3M IP traffic, sent 271.9M IP traffic.

[cut a bunch of hours of logs that just looked the same]

Aug 09 20:15:24 agrajag systemd[1]: Starting Syncoid ZFS synchronization from zroot/home to root@home.elis.nu:zroot/backups/agrajag/zroot/home...
Aug 09 20:15:24 agrajag systemd[1]: Started Syncoid ZFS synchronization from zroot/home to root@home.elis.nu:zroot/backups/agrajag/zroot/home.
Aug 09 20:15:25 agrajag syncoid[77167]: WARN: lzop not available on target ssh:-S /tmp/syncoid-root@home.elis.nu-1628532924 root@home.elis.nu - sync will continue without compression.
Aug 09 20:15:25 agrajag syncoid[77167]: WARN: mbuffer not available on target ssh:-S /tmp/syncoid-root@home.elis.nu-1628532924 root@home.elis.nu - sync will continue without target buffering.
Aug 09 20:15:26 agrajag syncoid[77167]: NEWEST SNAPSHOT: autosnap_2021-08-09_18:15:24_frequently
Aug 09 20:15:26 agrajag syncoid[77167]: Sending incremental zroot/home@autosnap_2021-08-09_08:15:38_frequently ... autosnap_2021-08-09_18:15:24_frequently (~ 217.5 MB):
Aug 09 20:15:49 agrajag systemd[1]: syncoid-zroot-home.service: Succeeded.
Aug 09 20:15:49 agrajag systemd[1]: syncoid-zroot-home.service: Consumed 3.413s CPU time, received 32.5M IP traffic, sent 211.6M IP traffic.
```

It for sure **looks** like it only sends a single snapshot, but here's a list of my 20 last snapshots on the system where I took these logs from:
```
zroot/home@autosnap_2021-08-08_15:00:07_hourly      5.98M      -     18.3G  -
zroot/home@autosnap_2021-08-08_16:00:07_hourly      5.79M      -     18.3G  -
zroot/home@autosnap_2021-08-08_17:00:07_hourly      5.74M      -     18.3G  -
zroot/home@autosnap_2021-08-08_18:00:06_hourly      27.3M      -     18.4G  -
zroot/home@autosnap_2021-08-08_19:00:02_hourly      30.8M      -     18.5G  -
zroot/home@autosnap_2021-08-08_20:00:05_hourly      13.7M      -     18.5G  -
zroot/home@autosnap_2021-08-09_06:15:06_daily          0B      -     18.5G  -
zroot/home@autosnap_2021-08-09_06:15:06_hourly         0B      -     18.5G  -
zroot/home@autosnap_2021-08-09_07:00:06_hourly      9.98M      -     18.5G  -
zroot/home@autosnap_2021-08-09_08:00:38_hourly      20.2M      -     18.3G  -
zroot/home@autosnap_2021-08-09_08:15:38_frequently  19.5M      -     18.4G  -
zroot/home@autosnap_2021-08-09_08:30:00_frequently  29.7M      -     18.4G  -
zroot/home@autosnap_2021-08-09_08:45:39_frequently  16.6M      -     14.8G  -
zroot/home@autosnap_2021-08-09_17:51:36_hourly         0B      -     14.8G  -
zroot/home@autosnap_2021-08-09_17:51:36_frequently     0B      -     14.8G  -
zroot/home@autosnap_2021-08-09_18:00:39_hourly         0B      -     14.8G  -
zroot/home@autosnap_2021-08-09_18:00:39_frequently     0B      -     14.8G  -
zroot/home@autosnap_2021-08-09_18:15:24_frequently  26.9M      -     14.8G  -
zroot/home@autosnap_2021-08-09_18:30:39_frequently  21.2M      -     14.8G  -
zroot/home@autosnap_2021-08-09_18:45:24_frequently  9.82M      -     14.8G  -
```

And this is the 20 last snapshots of where I send them to:
```
zroot/backups/agrajag/zroot/home@autosnap_2021-08-08_14:00:07_hourly      20.9M      -     18.3G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-08_15:00:07_hourly      5.95M      -     18.3G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-08_16:00:07_hourly      5.75M      -     18.3G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-08_17:00:07_hourly      5.70M      -     18.3G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-08_18:00:06_hourly      27.2M      -     18.4G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-08_19:00:02_hourly      30.8M      -     18.5G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-08_20:00:05_hourly      13.6M      -     18.5G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_06:15:06_daily          0B      -     18.5G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_06:15:06_hourly         0B      -     18.5G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_07:00:06_hourly      9.94M      -     18.5G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_08:00:38_hourly         0B      -     18.3G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_08:00:38_frequently     0B      -     18.3G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_08:15:38_frequently  19.4M      -     18.4G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_08:30:00_frequently  29.6M      -     18.4G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_08:45:39_frequently  16.6M      -     14.8G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_17:51:36_hourly         0B      -     14.8G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_17:51:36_frequently     0B      -     14.8G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_18:00:39_hourly         0B      -     14.8G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_18:00:39_frequently     0B      -     14.8G  -
zroot/backups/agrajag/zroot/home@autosnap_2021-08-09_18:15:24_frequently     0B      -     14.8G  -
```

So of course I miss the last two frequently snapshots on the target host since time is 18:50 UTC as of writing, and last sync action was 18:15 UTC. So snapshots 18:30 UTC and 18:45 UTC has been created locally but not sent of yet since I sync at `*:15:00`. But as you can see it sends more than one snapshot. Then I have sanoid cleaning up certain old snapshots on the other side to match the retention rules that I use on my laptop.

### Actually looking at your data:
I find the end of this interesting:
```
Aug 09 02:00:31 myhost systemd[1]: syncoid-rpool-safe.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
```

I also find it a bit odd to have the options to ignore the known hosts file rather than making sure it's the correct host.

It just dawned on me, I'm pretty sure that the issue isn't what's done in this PR, the issue you're facing is from this previous PR that just got merged #98455. I think it's due to the new hardening of the syncoid services. Looking at your configuration, you keep your secret ssh key in agenix which make them show up in `/var/run/secrets`, which I'm fairly certain that the syncoid service aren't allowed to read from.

What I would do is to add the following:
```nix
{
  # Bind mount syncoid ssh key
  fileSystems."/var/lib/syncoid/.ssh/id_ed25519" = {
    device = config.age.secrets."zfs/id_ed25519".path;
    options = [ "bind" "noauto" "x-systemd.automount" ];
  };

  # Then use the ssh key from the state directory
  commands."rpool/safe".sshKey = "/var/lib/syncoid/.ssh/id_ed25519";
}
```
(And yes, I know it's a file, before you may ask, it's perfectly fine to bind-mount a file).

EDIT: This is another way that I think should work without the bindmount:
```nix
{
  # Make sure to put this secret so syncoid can read it
  age.secrets."zfs/id_ed25519".path = "/var/lib/syncoid/.ssh/id_ed25519";
}
```
