From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Thu, 18 Feb 2021 18:48:27 +0000
Message-ID: <112891.c781559536@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-781559536
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that you can actually configure systemd to read from
alternative paths with `SYSTEMD_UNIT_PATH`

> When the variable $SYSTEMD_UNIT_PATH is set, the contents of this variable overrides the unit load path. If $SYSTEMD_UNIT_PATH ends with an empty component (":"), the usual unit load path will be appended to the
contents of the variable

https://www.freedesktop.org/software/systemd/man/systemd.unit.html

perhaps we can add that to the systemd module to support the dysonmia
usecase?

This way we can reintroduce the behaviour without having to patch or
recompile systemd

On Thu, 18 Feb 2021, 19:26 Sander van der Burg, <notifications@github.com>
wrote:

> Too bad that this is already pushed forward -- I was hoping that we could
> still somehow retain the ability to manage persistent mutable systemd units
> (the directory in which these files are stored is not so important, it
> could also very well be /usr/lib/systemd or another folder)
>
> Of course, I can provide a patched systemd version and override the
> systemd package so that this functionality is restored. Still, I don't see
> this really as a step forward.
>
> Anyway, since the majority believes it is not something we should keep,
> then I'll have to investigate how I can best support my use cases, without
> relying on the availability this feature anymore.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-781546478>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI3ZQPWYOKXVSZIJAI3S7VLVNANCNFSM4XQSRSMQ>
> .
>
