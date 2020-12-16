From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-run: can't use MIT shared memory
Date: Wed, 16 Dec 2020 10:31:49 +0000
Message-ID: <104412.c746058150@nixpkgs.nixlore.dev>
In-Reply-To: <104412@nixpkgs.nixlore.dev>
References: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412#issuecomment-746058150
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the bug is still reproducible with `069f183f16c`. So there is a folder `/dev/shm` but this folder is empty. It also turns out that this folder is also empty in the host system:

```
$ ls -al /dev/shm
total 0
drwxrwxrwt  2 root root   40 déc.  16 11:30 .
drwxr-xr-x 21 root root 4140 déc.  16 11:28 ..

$ steam-run bash
bash-4.4$ ls -al /dev/shm
total 0
drwxrwxrwt  2 nobody nogroup   40 déc.  16 11:30 .
drwxr-xr-x 21 nobody nogroup 4140 déc.  16 11:28 ..
```
