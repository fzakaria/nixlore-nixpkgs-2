From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Thu, 28 Nov 2024 11:45:35 +0000
Message-ID: <147801.c2505927014@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-2505927014
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > By the way I've managed get working ceph on **privileged** container
> > ```
> >    fileSystems."/storage/shared" = {
> >     device = "user_that_you_created@ceph_fsid.cephfs_name=/directory/that/you/shared/for/the/user";
> >       fsType = "ceph";
> >       options = [
> >         "mon_addr=192.168.0.100"
> >         "conf=/var/keys/ceph_shared"
> >       ];
> >     };
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > `/var/keys/ceph_shared` contains fsid and mon_hosts from ceph and key for user. More info here [https://docs.ceph.com/en/final/rados/operations/user-management/#adding-a-user](https://docs.ceph.com/en/latest/rados/operations/user-management/#adding-a-user) and [https://docs.ceph.com/en/final/cephfs/mount-using-kernel-driver/](https://docs.ceph.com/en/latest/cephfs/mount-using-kernel-driver/)
> > Gonna try on unprivileged later. I guess I tried that but it didn't work so why I started using privileged
> 
> Is there any way to get this working with the FUSE driver instead? seems like the kernel driver is less supported

For me it's the only way I got it working at that time. I especially wanted to get FUSE working since I would use unprivileged containers. Maybe something changed. 

Recently I got an Idea to try something like sshfs to ceph host. It was really frustrating to get it working
