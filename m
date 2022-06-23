From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Thu, 23 Jun 2022 22:05:54 +0000
Message-ID: <153665.c1164926729@nixpkgs.nixlore.dev>
In-Reply-To: <153665@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#issuecomment-1164926729
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With wegank's 17.1.4 prl-tools (not tested 17.1.3), Im getting the following output from the `prltoolsd` service, along with missing functionality such as no dynamic resolution scaling:
```
Jun 23 07:40:53 dev systemd[1]: Started Parallels Tools' service.
Jun 23 07:40:53 dev prltoolsd[715]: sh: line 1: awk: command not found
Jun 23 07:40:53 dev prltoolsd[737]: sh: line 1: /usr/bin/prlfsmountd: No such file or directory
Jun 23 07:40:53 dev prltoolsd[752]: sh: line 1: /usr/bin/prlfsmountd: No such file or directory
Jun 23 08:22:34 dev prltoolsd[9848]: sh: line 1: /usr/bin/prlfsmountd: No such file or directory
```

Adding `gawk` to the `prltoolsd` service's path only addresses the second log line, but functionality seems to be the same as before.

kernel 5.18
