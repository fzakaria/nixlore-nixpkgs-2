From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix linking login and swap tools to bin output
Date: Thu, 13 Jul 2023 22:23:23 +0000
Message-ID: <242647.c1634992954@nixpkgs.nixlore.dev>
In-Reply-To: <242647@nixpkgs.nixlore.dev>
References: <242647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242647#issuecomment-1634992954
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe unrelated but not sure where to post it.

```
gauss | libtoolize: copying file 'config/lt~obsolete.m4'
gauss | error: build of '/nix/store/ii4zcx9mmdvqzlzhr8sg2jr95sv2w7gh-extra-utils.drv' on 'ssh://nix-abel@abel' failed: output '/nix/store/6pp2j68hs1maw704allmh6ilfv4dajwy-extra-utils' is not allowed to refer to the following paths:
gauss |          /nix/store/s4hissbnm8rymic4ifn24qdck5qk1f42-util-linux-2.39-mount
gauss | error: builder for '/nix/store/ii4zcx9mmdvqzlzhr8sg2jr95sv2w7gh-extra-utils.drv' failed with exit code 1;
gauss |        last 10 log lines:

```

Its probably related to zfs linking to util-linux as in:

```
substituteInPlace ./module/os/linux/zfs/zfs_ctldir.c \                                                             
  --replace '"/usr/bin/env", "umount"' '"${util-linux}/bin/umount", "-n"' \                                        
  --replace '"/usr/bin/env", "mount"'  '"${util-linux}/bin/mount", "-n"'               
```

Asked around but nobody had the problem so it mite be specific to my config. If that's the case, please ignore.
