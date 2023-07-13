From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Thu, 13 Jul 2023 16:19:31 +0000
Message-ID: <147801.c1634531119@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-1634531119
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way I've managed get working ceph on **privileged** container

```
   fileSystems."/storage/shared" = {
    device = "user_that_you_created@ceph_fsid.cephfs_name=/directory/that/you/shared/for/the/user";
      fsType = "ceph";
      options = [
        "mon_addr=192.168.0.100"
        "conf=/var/keys/ceph_shared"
      ];
    };
```

`/var/keys/ceph_shared` contains fsid and mon_hosts from ceph and key for user. More info here https://docs.ceph.com/en/latest/rados/operations/user-management/#adding-a-user 
and https://docs.ceph.com/en/latest/cephfs/mount-using-kernel-driver/

Gonna try on unprivileged later. I guess I tried that but it didn't work so why I started using privileged
