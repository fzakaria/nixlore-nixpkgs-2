From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pleroma: fix release cookie generator
Date: Fri, 06 May 2022 17:36:04 +0000
Message-ID: <171831.c1119842277@nixpkgs.nixlore.dev>
In-Reply-To: <171831@nixpkgs.nixlore.dev>
References: <171831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171831#issuecomment-1119842277
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does nothing since the cookie value is the string "/var/lib/pleroma/.cookie", not the file's contents.

:facepalm: Hence the bonkers wrapper I came with. I totally forgot that one.

> The erlang documentation explicitly says that the cookie mechanism is not supposed to provide any cryptographical security, just prevent accidental connection of clusters.

```
Authentication determines which nodes are allowed to communicate with each other. In a network of different Erlang nodes, it is built into the system at the lowest possible level. All nodes use a magic cookie, which is an Erlang atom, when connecting another node.
```

https://www.erlang.org/doc/reference_manual/distributed.html

From what I understand, it's still used as a Authentication token. Abeit cryptographically insecure as stated by the doc.

--------------

> So I think leaving it at this fixed value of "/var/lib/pleroma/.cookie" until a proper solution has been agreed upon (in https://github.com/NixOS/nixpkgs/issues/166229) is just fine.

Agree. Closing that PR.
