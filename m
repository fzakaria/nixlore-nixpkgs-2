From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] signal-desktop: 5.11.0 -> 5.12.0
Date: Wed, 04 Aug 2021 12:04:17 +0000
Message-ID: <132644.c892601504@nixpkgs.nixlore.dev>
In-Reply-To: <132644@nixpkgs.nixlore.dev>
References: <132644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132644#issuecomment-892601504
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test signal-desktop

```
Exception: command `su - alice -c 'file ~/.config/Signal/sql/db.sqlite' | grep 'db.sqlite: data'` failed (exit code 1)
```
Looks like a transient/random failure due to `file` sometimes recognizing the "random" data. I'll improve that part of the test.
