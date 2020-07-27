From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 27 Jul 2020 03:44:05 +0000
Message-ID: <92106.c664103145@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-664103145
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after further reviewing it seems I get these errors when a download is finished:
> 
> ```
> bla.mkv error moving "/var/lib/transmission/.incomplete/bla.mkv" to "/var/download/finished/sorted/bla.mkv": Unable to open new file: Read-only file system (torrent.c:3161)
> ```
> 
> This seems to be because `ReadWritePaths` only points to `stateDir` and not `download-dir` or `incomplete-dir`

Thanks for the report! Only `stateDir` is normal because of `BindPaths=`. But I fear that torrents loaded before the change of this PR keep their paths to the previously configured `download-dir`. Indeed with this current PR `transmission-daemon` is always configured to download in `/var/lib/transmission/Downloads`, but maybe this applies only to new torrents, I'll have to test. In such case it would indeed be better to add those paths to `ReadWritePaths=` and the AppArmor profile for backward-compatibility.

I'm using `BindPaths=` because granting `transmission-daemon` access to these paths wasn't reliable because parent directories could prevent access.
Also, I've drop the use of `systemd-tmpfiles` to create those paths because it would fail when their parent directories is not already owned by `cfg.user`, as explained in the comments.
