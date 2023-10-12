From: "marrobHD" <marrobHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Thu, 12 Oct 2023 13:16:49 +0000
Message-ID: <260670.c1759596569@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-1759596569
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you saying you have success using systemd credentials in an LXC container? Is it a nested or privileged container?
> Did you have to implement the following?

It is an unprivileged container with fuse and nesting enabled. 
No extra config was required. I was able to get step-ca (which uses LoadCredential) running in an lxc.
Sadly I cannot overwrite "LoadCredential=" anymore...
```
[root@nix-exp1:~]# mount | grep run
tmpfs on /run type tmpfs (rw,nosuid,nodev,size=32945600k,mode=755,uid=100000,gid=100000,inode64)
ramfs on /run/keys type ramfs (rw,nosuid,nodev,relatime,mode=750)
tmpfs on /run/wrappers type tmpfs (rw,nodev,relatime,size=65891196k,mode=755,uid=100000,gid=100000,inode64)
none on /run/secrets-for-users.d type ramfs (rw,nosuid,nodev,relatime,mode=751)
none on /run/secrets.d type ramfs (rw,nosuid,nodev,relatime,mode=751)
tmpfs on /run/user/0 type tmpfs (rw,nosuid,nodev,relatime,size=13178236k,nr_inodes=3294559,mode=700,uid=100000,gid=100000,inode64)
```
