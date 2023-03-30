From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 22:44:37 +0000
Message-ID: <223932.c1491059406@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1491059406
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that specific issue is not exactly related, but I think there is a sort of issue. That seems to be more of an issue with `automount` home directories, which is another thing to consider.
> 
> systemd will take care of it in _most_ cases, because of the implicit ordering of mount units and because it does create intermediate directories when needed, but here's the problem that could come up: `systemd-tmpfiles-setup.service` can run _before_ a remote FS in the user's `$HOME` path is mounted. This can cause two things to happen.
> 
>     1. If the remote FS is mounted at `$HOME` directly, `systemd-tmpfiles-setup.service` will just make that directory exist beforehand, which is fine, although `homeMode` won't be set correctly once the FS is mounted.
> 
>     2. If the remote FS is a parent directory of `$HOME`, `systemd-tmpfiles-setup.service` will make the home directory _in the mountpoint directory_ and not in the FS, and then when the remote FS is mounted, it won't have the home directory in it.

I see... `2` is I think the original root cause of the issue and `1` also seems a problem, but less egregious.

Perhaps the oneshot services are the best way to go, here... what do you think?
