From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: add filesystem helpers
Date: Tue, 31 Oct 2023 22:16:04 +0000
Message-ID: <258487.c1788111339@nixpkgs.nixlore.dev>
In-Reply-To: <258487@nixpkgs.nixlore.dev>
References: <258487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258487#issuecomment-1788111339
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the nixos option `fileSystems` for this. 

https://search.nixos.org/options?channel=unstable&show=fileSystems&from=0&size=50&sort=relevance&type=packages&query=filesystems

It acts as an automount and it is configured to unmount it after files have not been accessed for a while. This closes any TCP connections to remote hosts and releases rclones memory.

```nix
fileSystems."/run/media/remote/rclone-my-remote" = {
  device = "my-remote:";
  fsType = "rclone";
  options = [
    "ro"
    "allow_other"
    "_netdev"
    "noauto"
    "x-systemd.automount"
    "x-systemd.idle-timeout=60"

    # rclone specific
    "env.PATH=/run/wrappers/bin" # for fusermount3
    "config=/etc/rclone-my-remote.conf"
    # "cache_dir=/tmp/rclone-mount"
  ];
};
```

Maybe the `env.PATH` line is not needed anymore, I have not tested that yet.
