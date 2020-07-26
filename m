From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Sun, 26 Jul 2020 08:52:22 +0000
Message-ID: <92106.c663960431@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-663960431
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after further reviewing it seems I get these errors when a download is finished:
```
bla.mkv error moving "/var/lib/transmission/.incomplete/bla.mkv" to "/var/download/finished/sorted/bla.mkv": Unable to open new file: Read-only file system (torrent.c:3161)
```

This seems to be because `ReadWritePaths` only points to `stateDir` and not `download-dir` or `incomplete-dir`
