From: "firecat53" <firecat53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Mon, 27 Nov 2023 18:47:40 +0000
Message-ID: <251062.c1828421860@nixpkgs.nixlore.dev>
In-Reply-To: <251062@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#issuecomment-1828421860
X-GitHub-Login: firecat53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be missing `/run/wrappers/bin` from $PATH which allows `restic-<host> mount` to work. Otherwise I'm getting the error:
```
$ sudo restic-laptop mount --allow-other .local/tmp/mnt/
repository 5451d26a opened (version 2, compression level auto)
[0:04] 100.00%  11 / 11 index files loaded
fusermount: exec: "fusermount": executable file not found in $PATH
unable to umount (maybe already umounted or still in use?): exec: "fusermount": executable file not found in $PATH
```
Should this be a separate bug report? Thanks! Otherwise it's a great PR!
