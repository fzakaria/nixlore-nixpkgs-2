From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: run newuidmap/newgidmap from PATH
Date: Fri, 22 Sep 2023 00:56:03 +0000
Message-ID: <255988.c1730579545@nixpkgs.nixlore.dev>
In-Reply-To: <255988@nixpkgs.nixlore.dev>
References: <255988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255988#issuecomment-1730579545
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping I could just pass unqualified `newuidmap` and `newgidmap` to take them from `PATH`, but nsjail [uses `execve`](https://github.com/google/nsjail/blob/d7cf1a9c0d6131ed5d55ca0b308ac705a9f67030/subproc.cc#L614C3-L614C9) so this requires a patch. I guess just a simple replacement of `execve` with `execvpe` should be enough.

> Also, the PATH version allows to specify «root can use uidmaps but non-root cannot», as it works now.

What do you mean by this? I don't see how the choice between `PATH`, `/run/wrappers/bin` or the store path has any security impact. Also, `newuidmap` is not even used if you are root; nsjail just writes directly to `/proc/<pid>/uid_map`.
