From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Fri, 13 Jan 2023 10:10:45 +0000
Message-ID: <210375.c1381602217@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381602217
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the socket of gpg-agent used? Is gnupg creating an extra directory with a hash inside /run/user/$USER/gnupg?
> 
> I debugged such a case, where the GNUPGHOME env changed the socket location those not finding gpg-agent and starting it's own which can't find pinentry, recently. There is no easy fix to this other than symlinking the socket, changing the location in all unit files or reverting to the default gnupg home directory.

Dear Sandro,  @SuperSandro2000 

I am new to this so do not follow directly.  As far as I can see - while gpg is waiting for password - 

```sh
[nrb@vps-6ec22220:~]$ ls -la /run/user/1000/
total 0
drwx------ 4 nrb  users 100 Jan 12 15:09 .
drwxr-xr-x 4 root root   80 Jan 12 20:27 ..
srw-rw-rw- 1 nrb  users   0 Jan 12 15:09 bus
drwx------ 3 nrb  users 100 Jan 12 15:10 gnupg
drwxr-xr-x 4 nrb  users 120 Jan 13 09:54 systemd

[nrb@vps-6ec22220:~]$ ls -la /run/user/1000/gnupg/
d.pisx3d9ruh4ygwzicgmeb5rd/ S.gpg-agent                 S.gpg-agent.ssh             

[nrb@vps-6ec22220:~]$ ls -la /run/user/1000/gnupg/
total 0
drwx------ 3 nrb users 100 Jan 12 15:10 .
drwx------ 4 nrb users 100 Jan 12 15:09 ..
drwx------ 2 nrb users 120 Jan 12 15:10 d.pisx3d9ruh4ygwzicgmeb5rd
srw------- 1 nrb users   0 Jan 12 15:09 S.gpg-agent
srw------- 1 nrb users   0 Jan 12 15:09 S.gpg-agent.ssh

[nrb@vps-6ec22220:~]$ 
```
