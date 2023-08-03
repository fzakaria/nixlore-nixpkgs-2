From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/ld-wrapper: Don't attempt to escape special characters
Date: Thu, 03 Aug 2023 16:41:19 +0000
Message-ID: <226166.c1664304085@nixpkgs.nixlore.dev>
In-Reply-To: <226166@nixpkgs.nixlore.dev>
References: <226166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226166#issuecomment-1664304085
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should just pass arguments as is without an extra expabsion, say as:

I think the point is that if you're using a response file it's because your argv may overflow the max argv length and fail. In the case that would fail, I think @babbaj's fix would work: echo is a shell builtin, so will not result in overflowing.

Consider:

```
> echo $(echo {1..180000}) | wc -w
180000
```

vs

```
$ echo $($(which echo) {0..180000})
bash: /run/current-system/sw/bin/echo: Argument list too long
```

(The former being the builtin, the latter being an execve from the shell to a binary).

This change looks reasonable to me.
