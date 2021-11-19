From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_openssh:_add_patch_from_debian_to_display_ssh-k?= =?utf-8?q?eygen_command_when_hos=E2=80=A6?=
Date: Fri, 19 Nov 2021 20:30:04 +0000
Message-ID: <146562.c974429218@nixpkgs.nixlore.dev>
In-Reply-To: <146562@nixpkgs.nixlore.dev>
References: <146562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146562#issuecomment-974429218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative most people will take is to completely delete the file which is even worse.
A key change most of the time happens because of a re-installation and having that command handy makes NixOS more usable.

> Anyway... error messages aren't the proper place to tell users any possible reasonable next-step to do.

That comment is also from the thread which I think is very wrong. Having some guidance in an error message is always very helpful and makes software easier to use. Take a look at rust error messages which suggest often the right code fixes which makes understanding the problem and fixing it easier.

To get back on topic: How about we change the message to something like

```
If you know the key change is intentional the host key can be remove with:
ssh-keygen -f "/home/user/.ssh/known_hosts" -R "host"
```

I think that should be enough to inform an end user about the implications and let them make a well thought decision.
