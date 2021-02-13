From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sat, 13 Feb 2021 14:35:05 +0000
Message-ID: <112891.c778627881@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778627881
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh darn it.

I was under the assumption each unit file would be its own derivation but
the entire unit directory is.

Ignore what I said.

Perhaps we could change that though...

On Sat, 13 Feb 2021, 11:50 erikarvstedt, <notifications@github.com> wrote:

> @arianvp <https://github.com/arianvp> /etc/systemd/system is a symlink to
> a store path:
>
> realpath /etc/systemd/system
> # => /nix/store/7gs...-system-units
> namei /etc/systemd/system
>
> How is it possible to mutably write to /etc/systemd/system?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778598844>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI7DVRE5GTFA6VODEFLS6ZKQNANCNFSM4XQSRSMQ>
> .
>
