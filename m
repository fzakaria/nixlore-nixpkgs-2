From: "buxel" <buxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Tue, 31 Oct 2023 21:42:26 +0000
Message-ID: <258487.c1788077319@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1788077319
X-GitHub-Login: buxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin please forgive my ignorance but should this allow using rclone in a systemd mount unit as described [here](https://rclone.org/commands/rclone_mount/#rclone-as-unix-mount-helper)? 

To my understanding the mount helpers should do the job but they do not seem to get picked up by `systemd.mounts`

```
    # Trying to make systemd see the mount helpers. Most likely not everything is required
    environment.systemPackages = [ pkgs.rclone ];
    system.fsPackages = [ pkgs.rclone ];
    systemd.packages = [ pkgs.rclone ];
    
    systemd.mounts = [{
      description = "Rclone mount test";
      what = cfg.remote;
      where = cfg.mountPath;
      type = "rclone";  # error: unknown filesystem type 'rclone'.
      options = "rw,_netdev,allow_other,args2env,vfs-cache-mode=writes,config=${configFile},cache-dir=${cfg.cacheDir}"; 
    }]; 
```
Any pointers would be greatly appreciated! 😃
