From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Sat, 12 Dec 2020 22:27:10 +0000
Message-ID: <103680.c743913937@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-743913937
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have the same issue. Meanwhile I'm using an older version installed from 20.03 `https://github.com/NixOS/nixpkgs/archive/f05c380a51da.tar.gz`, but I would much prefer have a new version. So far I can still reproduce the bug:

```
$ ls -al $(which nextcloud)
lrwxrwxrwx 1 root root 80 janv.  1  1970 /run/current-system/sw/bin/nextcloud -> /nix/store/87lxd5fn78hwgylpbcklppni0hd0xl81-nextcloud-client-3.0.3/bin/nextcloud

$ md5sum /nix/store/87lxd5fn78hwgylpbcklppni0hd0xl81-nextcloud-client-3.0.3/bin/nextcloud
197980327a2e25a1142c116ef759ba71  /nix/store/87lxd5fn78hwgylpbcklppni0hd0xl81-nextcloud-client-3.0.3/bin/nextcloud

$ nextcloud
Segmentation fault (core dumped)
```

However, I'm not sure to know how to get a backtrace, let me know how I could provide more information.

-- EDIT --
Ok, the it appears to be a problem of cache (explains why some of you solved the problem), and the solution is given on the upstream bug report https://github.com/nextcloud/desktop/issues/2636 :

```
mv .cache/Nextcloud/ .cache/Nextcloud_old
```
