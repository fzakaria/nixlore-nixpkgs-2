From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: photoprism: thinks assests location is read-only filesystem
Date: Fri, 24 Feb 2023 18:41:36 +0000
Message-ID: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since photoprism is now packages for NixOS I wanted to try it out. However I can't get it to run. Frist it complains about various folder not being able to create. I created them manually and then added 0777 permissions (for testing). However for the `serial` it complained about not being able to create it. So I created it also and made it 0777. It complains now about read-only file sysem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable photoprism; I use config like:

```
    # Photoprism
    services.photoprism = {
        enable = true;
        storagePath = "/data/photoprism";
        settings = {
            PHOTOPRISM_ADMIN_USER = "admin";
            PHOTOPRISM_ADMIN_PASSWORD = "some_super_secret_password";  # will change the password file later
            PHOTOPRISM_DEFAULT_LOCALE = "en";
        };
        port = 2342;
        originalsPath = "/data/Pictures";
    };
```

3. Create the `/data/photoprism` folder (owner: root, permissions 0777)
4. Create the ``/data/Pictures` folder (owner: root, permissions 0777)
5. Rebuild, check systemd status:
It will complain about lots of folder. Create them (owner: root, permissions 0777):

```
[root@servi:/data/photoprism]# ls -al
total 69
drwxrwxrwx  8 root root  9 Feb 24 19:27 .
drwxrwxrwx 14 root root 14 Feb 24 19:17 ..
drwxrwxrwx  2 root root  2 Feb 24 19:24 albums
drwxrwxrwx  2 root root  2 Feb 24 19:15 backup
drwxrwxrwx  4 root root  4 Feb 24 19:22 cache
drwxrwxrwx  3 root root  3 Feb 24 19:23 config
-rwxrwxrwx  1 root root  0 Feb 24 19:27 serial
drwxrwxrwx  2 root root  2 Feb 24 19:22 sidecar
drwxrwxrwx  2 root root  2 Feb 24 19:14 users
```

(There's a few subfolders....)

6. After creating all the folders, it complaind about the serial file. So I crated it with permissions 0777 also. However it keeps complaining about it:

```
systemctl status photoprism.service
○ photoprism.service - Photoprism server
     Loaded: loaded (/etc/systemd/system/photoprism.service; enabled; preset: enabled)
     Active: inactive (dead) since Fri 2023-02-24 19:38:59 CET; 227ms ago
   Duration: 5.873s
    Process: 70178 ExecStartPre=/nix/store/xq4wj07fpk5ib3c9gsrrlfxa7mgswnh8-unit-script-photoprism-pre-start/bin/photoprism-pre-start (code=exited, status=0/SUCCESS)
    Process: 70292 ExecStart=/nix/store/1775l2920q58manppsgsx0byyarcyy44-unit-script-photoprism-start/bin/photoprism-start (code=exited, status=0/SUCCESS)
   Main PID: 70292 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 11.803s

Feb 24 19:38:47 servi systemd[1]: Starting Photoprism server...
Feb 24 19:38:53 servi photoprism-pre-start[70178]: time="2023-02-24T19:38:53+01:00" level=error msg="could not create /data/photoprism/serial: open /data/photoprism/serial: read-only file system"
Feb 24 19:38:53 servi systemd[1]: Started Photoprism server.
Feb 24 19:38:59 servi photoprism-start[70292]: time="2023-02-24T19:38:59+01:00" level=error msg="could not create /data/photoprism/serial: open /data/photoprism/serial: read-only file system"
Feb 24 19:38:59 servi systemd[1]: photoprism.service: Deactivated successfully.
Feb 24 19:38:59 servi systemd[1]: photoprism.service: Consumed 11.803s CPU time, no IP traffic.
```

Obviously it's not a read-only filesystem, otherwise I would not have been about to create the folders and the `serial` file.

I have no idea under which user photoprism is to run and also no idea why it keeps complaining that it can't create folders and now that it's a read-only file system.



### Notify maintainers
@BeneSim 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 23.05 (Stoat), 23.05pre456790.988cc958c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218061
