From: "jmettes" <jmettes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: Unable to load host key, empty file
Date: Thu, 21 Jan 2021 08:24:38 +0000
Message-ID: <98842.c764467057@nixpkgs.nixlore.dev>
In-Reply-To: <98842@nixpkgs.nixlore.dev>
References: <98842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98842#issuecomment-764467057
X-GitHub-Login: jmettes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My gut suspicion is that it may have something to do with the ssh daemon ExecStartPre script

```
$ systemctl status sshd
● sshd.service - SSH Daemon
   Loaded: loaded (/nix/store/dviqzcwdg9v44ypx4cc08x7fridj5sb1-unit-sshd.service/sshd.service; enabled; vendor preset: enabled)
   Active: active (running) since Thu 2021-01-21 08:17:19 UTC; 26s ago
  Process: 738 ExecStartPre=/nix/store/d74vzqm4a736y2x6x6nshpihdz3pf7sm-unit-script-sshd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 745 (sshd)
       IP: 12.1K in, 11.3K out
    Tasks: 1
   Memory: 4.2M
      CPU: 93ms
   CGroup: /system.slice/sshd.service
           └─745 /nix/store/0jdyhnaz6vlaw9m4z0sfq4pihlj6b1g7-openssh-8.1p1/bin/sshd -f /etc/ssh/sshd_config
```

Perhaps there's some race condition in creating the files on start and they somehow end up being empty.

```
$ cat /nix/store/d74vzqm4a736y2x6x6nshpihdz3pf7sm-unit-script-sshd-pre-start
#! /nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash -e
# Make sure we don't write to stdout, since in case of
# socket activation, it goes to the remote side (#19589).
exec >&2

mkdir -m 0755 -p /etc/ssh

if ! [ -f "/etc/ssh/ssh_host_rsa_key" ]; then
    ssh-keygen \
      -t "rsa" \
      -b 4096 \
       \
       \
       \
      -f "/etc/ssh/ssh_host_rsa_key" \
      -N ""
fi
if ! [ -f "/etc/ssh/ssh_host_ed25519_key" ]; then
    ssh-keygen \
      -t "ed25519" \
       \
       \
       \
       \
      -f "/etc/ssh/ssh_host_ed25519_key" \
      -N ""
fi
```

But for the case where the files exist previously, and then get replaced with empty copies completely baffles me.
