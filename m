From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Singularity install (non-nixOS) fails to run example container
Date: Thu, 30 Dec 2021 05:26:14 +0000
Message-ID: <151916.c1002878704@nixpkgs.nixlore.dev>
In-Reply-To: <151916@nixpkgs.nixlore.dev>
References: <151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151916#issuecomment-1002878704
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure thing. I'm testing on a different computer using a linux vm, without switching to your branch I'm now getting

```
singularity exec alpine.sif bash
ERROR  : No setuid installation found, for unprivileged installation use: ./mconfig --without-suid
```

this is more along the lines of what I was expecting when I tried on the other machine - possibly a different issue. With sudo, and creating the directory /var/singularity/mnt/session I was able to get a shell inside the container.

A possibly important detail, on the system above nix was installed using nix-user-chroot, could this be related? 

I will try your branch on the other machine likely early next week
