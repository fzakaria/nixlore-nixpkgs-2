From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Fri, 13 Jan 2023 10:46:29 +0000
Message-ID: <210375.c1381644938@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381644938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> [nrb@vps-6ec22220:~]$ ls -la /run/user/1000/gnupg/
> total 0
> drwx------ 3 nrb users 100 Jan 12 15:10 .
> drwx------ 4 nrb users 100 Jan 12 15:09 ..
> drwx------ 2 nrb users 120 Jan 12 15:10 d.pisx3d9ruh4ygwzicgmeb5rd
> srw------- 1 nrb users   0 Jan 12 15:09 S.gpg-agent
> srw------- 1 nrb users   0 Jan 12 15:09 S.gpg-agent.ssh
> ```

That is the problem. gpg-agent service does not allow changing the gnupg home directory because that also moves the socket location. I am not sure how the hash is calculated and if we could hardcode it somewhere but the easiest and least likely to break solution is to keep the default directory gnupg home directory.

> Workaround found.

That bypasses pinentry entirely and gnupg can open its own gpg-agent that works.
