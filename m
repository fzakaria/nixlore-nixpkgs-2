From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/minecraft-server: systemd hardening may be too restrictive
Date: Sun, 13 Dec 2026 14:02:29 +0000
Message-ID: <601486.c7673680907@nixpkgs.nixlore.dev>
In-Reply-To: <601486@nixpkgs.nixlore.dev>
References: <601486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601486#issuecomment-7673680907
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't used the module in a while, but this might've been introduced by [#549463](https://github.com/NixOS/nixpkgs/pull/549463) ? Especially the blanked ban on `"~@chown"`.
>
> Digging a bit with `strace` reveals a bunch of fchown calls roughly around world load, matching your logs which crash a few seconds after the server initializes.
>
> ```
> fchown(128</home/daroche/test/config/.7089685615130-1208994228paper-global.yml.tmp>, 1000, 100) = 0
> ```
>
> Too bad there aren't any module maintainers... I guess the right thing to to would be to remove the ban on chown calls ? And maybe also make syscalls fail like you did rather than killing the service.

Yeah, it may be related since this was merged 2 weeks ago and I haven't updated my server since then. I'd prefer to make syscalls fail instead of killing the entire service.
