From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-16_x: 16.15.0 -> 16.16.0
Date: Sat, 30 Jul 2022 14:45:28 +0000
Message-ID: <182431.c1200173801@nixpkgs.nixlore.dev>
In-Reply-To: <182431@nixpkgs.nixlore.dev>
References: <182431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182431#issuecomment-1200173801
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam this patch don't fixed error:
```
peertube-start[77762]: > peertube@4.2.1 start
peertube-start[77762]: > node dist/server
peertube-start[77762]: npm ERR! code EROFS
peertube-start[77762]: npm ERR! syscall mkdir
peertube-start[77762]: npm ERR! path /nix/store/0nwdj4gq20h0r15r36rl6603jaj46myn-peertube-4.2.1/.npm
peertube-start[77762]: npm ERR! errno -30
peertube-start[77762]: npm ERR! rofs EROFS: read-only file system, mkdir '/nix/store/0nwdj4gq20h0r15r36rl6603jaj46myn-peertube-4.2.1/.npm'
peertube-start[77762]: npm ERR! rofs Often virtualized file systems, or other file systems
peertube-start[77762]: npm ERR! rofs that don't support symlinks, give this error.
peertube-start[77762]: npm ERR! Log files were not written due to an error writing to the directory: /nix/store/0nwdj4gq20h0r15r36rl6603jaj46myn-peertube-4.2.1/.npm/_logs
peertube-start[77762]: npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
systemd[1]: peertube.service: Main process exited, code=exited, status=226/NAMESPACE
systemd[1]: peertube.service: Failed with result 'exit-code'.

```
