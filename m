From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 08:27:50 +0000
Message-ID: <194308.c1266582012@nixpkgs.nixlore.dev>
In-Reply-To: <194308@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#issuecomment-1266582012
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this, and it turns out that the case of "YES" matters. It needs to be:

```
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
```

and then `poetry` builds again. I'm personally fine with this approach, but I also remembered https://github.com/NixOS/nixpkgs/pull/193254#issuecomment-1261280933 earlier that advocates for using `no_proxy = '*'`, which is a narrower solution which could resolve the `poetry` case as well. So I submit it for your consideration.
