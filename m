From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: users.user."user".openssh.authorizedKeys.keys doesnt have expected behaviour
Date: Sun, 25 Sep 2022 10:42:11 +0000
Message-ID: <192598.c1257166099@nixpkgs.nixlore.dev>
In-Reply-To: <192598@nixpkgs.nixlore.dev>
References: <192598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192598#issuecomment-1257166099
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you look at sshd.service logs to see if there is an error when you try to login with a key?

> This option works for everyone AFAIK.

Hi @rapenne-s , thank you for your help, it seems like the problem was:

```
Authentication refused: bad ownership or modes for directory /
```

Ive checked for how to fix this error and run the following commands:
```
chmod go-w /home/user
chmod 700 /home/user/.ssh
```

But it seems like that hasnt resolved the issue. Does this have anything to do with nix's store permissions?

EDIT: Im running with / as tmpfs, could that be part of the problem?
