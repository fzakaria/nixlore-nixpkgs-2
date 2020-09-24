From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: /etc/shadow owned by root:shadow
Date: Thu, 24 Sep 2020 19:59:44 +0000
Message-ID: <98676.c698558270@nixpkgs.nixlore.dev>
In-Reply-To: <98676@nixpkgs.nixlore.dev>
References: <98676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98676#issuecomment-698558270
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the problem was that the script would say `Argument "root" isn't numeric in chown at ....` when doing:

```perl
chown getpwnam "root", getgrnam "shadow", "/etc/shadow";
```

So, for some reason, `getpwnam "root"` and `getgrnam "shadow"` aren't resolving the numeric ids.
