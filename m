From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apptainer is missing the /var/lib/apptainer/mnt/session directory
Date: Tue, 14 Nov 2023 12:07:02 +0000
Message-ID: <250581.c1810083078@nixpkgs.nixlore.dev>
In-Reply-To: <250581@nixpkgs.nixlore.dev>
References: <250581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250581#issuecomment-1810083078
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `/var/lib/apptainer/mnt/session` (the temporary fix for this issue) and ran the following and it seems to work fine:

```bash
yann in yann-desktop-nixos in ~ 
🐟 ❯ nix-shell -p apptainer -I nixpkgs=https://github.com/ShamrockLee/nixpkgs/archive/refs/heads/apptainer-localstatedir.zip --run 'apptainer run docker://alpine echo Hi'
INFO:    Converting OCI blobs to SIF format
WARNING: 'nodev' mount option set on /run/user/1000, it could be a source of failure during build process
INFO:    Starting build...
Getting image source signatures
Copying blob 96526aa774ef done  
Copying config e175fa54c5 done  
Writing manifest to image destination
Storing signatures
2023/11/14 13:05:32  info unpack layer: sha256:96526aa774ef0126ad0fe9e9a95764c5fc37f409ab9e97021e7b4775d82bf6fa
2023/11/14 13:05:32  warn xattr{etc/shadow} ignoring ENOTSUP on setxattr "user.rootlesscontainers"
2023/11/14 13:05:32  warn xattr{/run/user/1000/build-temp-1961815878/rootfs/etc/shadow} destination filesystem does not support xattrs, further warnings will be suppressed
INFO:    Creating SIF file...
Hi
```

Thank you for this fix!
