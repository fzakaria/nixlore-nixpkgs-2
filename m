From: "buxel" <buxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Tue, 31 Oct 2023 22:04:19 +0000
Message-ID: <258487.c1788100449@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1788100449
X-GitHub-Login: buxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin  I'm trying to mount as root as i would like to use it for backup on a server. Maybe that's a bad idea? Your example is also not using the `systemd.mounts` option, which I'm trying. 
I noticed this got merged quite recently so switching rclone to unstable made systemd pick up the helpers 👍 

As usual, i ran into the next problem: the mount is failing
```
> sudo systemctl start mnt-rclone-memory.mount
Oct 31 15:54:49 bender systemd[1]: Mounting Rclone mount test...
Oct 31 15:55:49 bender mount[31754]: Fatal error: mount not ready: /mnt/rclone/memory
Oct 31 15:55:49 bender systemd[1]: mnt-rclone-memory.mount: Mount process exited, code=exited, status=1/FAILURE
Oct 31 15:55:49 bender systemd[1]: mnt-rclone-memory.mount: Failed with result 'exit-code'.
Oct 31 15:55:49 bender systemd[1]: Failed to mount Rclone mount test.
```

My config is here: https://github.com/buxel/nixos/blob/main/modules/rclone/default.nix#L64
