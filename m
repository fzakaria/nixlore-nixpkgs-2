From: "buxel" <buxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Thu, 02 Nov 2023 15:29:02 +0000
Message-ID: <258487.c1790959788@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1790959788
X-GitHub-Login: buxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just followed the documentation from rclone:

```
    systemd.mounts = [{
      description = "Rclone mount test";
      after = [ "network-online.target" ];
      what = cfg.remote;
      where = cfg.mountPath;
      type = "rclone";
      options = "rw,_netdev,allow_other,args2env,vfs-cache-mode=writes,log-level=DEBUG,config=${cfg.configPath},cache-dir=${cfg.cacheDir}"; 
    }]; 

    systemd.automounts = [{
      after = [ "network-online.target" ];
      before = [ "remote-fs.target" ];
      where = cfg.mountPath;
      wantedBy = [ "multi-user.target" ];
    }];
```
 The logging does not give any indication of what is going wrong (like fusermout missing) other than that the daemon timed out.
 
 ```
Nov 02 08:34:20 bender systemd[1]: Mounting Rclone mount test...
Nov 02 08:34:20 bender mount[839770]: DEBUG : rclone: Version "1.64.2" starting with parameters ["/run/current-system/sw/bin/mount.rclone" "mount" "azure-data:" "/mnt/rclone/azure" "--allow-other" "--vfs-cach>
Nov 02 08:34:20 bender mount[839770]: DEBUG : rclone: systemd logging support activated
Nov 02 08:34:20 bender mount[839770]: DEBUG : Creating backend with remote "azure-data:"
Nov 02 08:34:20 bender mount[839770]: DEBUG : Using config file from "/run/agenix/rclone-conf"
Nov 02 08:35:20 bender mount[839770]: DEBUG : Daemon timed out. Terminating daemon pid 839778
Nov 02 08:35:20 bender mount[839770]: Fatal error: mount not ready: /mnt/rclone/azure
 ```
