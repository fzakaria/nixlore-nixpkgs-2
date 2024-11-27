From: "ArgentumCation" <ArgentumCation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Wed, 27 Nov 2024 03:22:12 +0000
Message-ID: <147801.c2502620091@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-2502620091
X-GitHub-Login: ArgentumCation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way I've managed get working ceph on **privileged** container
> 
> ```
>    fileSystems."/storage/shared" = {
>     device = "user_that_you_created@ceph_fsid.cephfs_name=/directory/that/you/shared/for/the/user";
>       fsType = "ceph";
>       options = [
>         "mon_addr=192.168.0.100"
>         "conf=/var/keys/ceph_shared"
>       ];
>     };
> ```
> 
> `/var/keys/ceph_shared` contains fsid and mon_hosts from ceph and key for user. More info here [https://docs.ceph.com/en/final/rados/operations/user-management/#adding-a-user](https://docs.ceph.com/en/latest/rados/operations/user-management/#adding-a-user) and [https://docs.ceph.com/en/final/cephfs/mount-using-kernel-driver/](https://docs.ceph.com/en/latest/cephfs/mount-using-kernel-driver/)
> 
> Gonna try on unprivileged later. I guess I tried that but it didn't work so why I started using privileged

Is there any way to get this working with the FUSE driver instead? seems like the kernel driver is less supported
