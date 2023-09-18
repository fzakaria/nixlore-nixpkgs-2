From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting NFS volumes stopped working
Date: Mon, 18 Sep 2023 11:43:17 +0000
Message-ID: <255803.c1723239674@nixpkgs.nixlore.dev>
In-Reply-To: <255803@nixpkgs.nixlore.dev>
References: <255803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255803#issuecomment-1723239674
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue, with very similar messages:

```
Sep 18 20:00:02 taiyi sudo[12581]: nevivurn : TTY=pts/0 ; PWD=/home/nevivurn ; USER=root ; COMMAND=/run/wrappers/bin/mount -t nfs4 [snip]:/data /mnt/[snip]/
Sep 18 20:00:02 taiyi sudo[12581]: pam_unix(sudo:session): session opened for user root(uid=0) by (uid=1000)
Sep 18 20:00:02 taiyi kernel: SELinux: Unable to set superblock options before the security server is initialized
Sep 18 20:00:02 taiyi kernel: SELinux: Unable to set superblock options before the security server is initialized
Sep 18 20:00:02 taiyi kernel: SELinux: Unable to set superblock options before the security server is initialized
```

I am running:

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.05 (Stoat), 23.05.20230917.5d017a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(nevivurn): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

It happened between 360a7d31c30abefdc490d203f80e3221b7a24af2...5d017a8822e0907fb96f7700a319f9fe2434de02, the only suspicious changes are kernel changes.

In particular, both 6.5.2->6.5.3 and 6.1.52->6.1.53 include the patch "vfs, security: Fix automount superblock LSM init problem, preventing NFS sb sharing" which I think seems suspicious, but I don't know enough to dig any further.

Any help would be appreciated.
