From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Tue, 05 Apr 2022 13:01:45 +0000
Message-ID: <138418.c1088675785@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-1088675785
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's get this unstuck.
My idea got some pushback (https://github.com/NixOS/nixpkgs/pull/158461) and there's obviously still a need (#167247).
So to summarize
 - `mainProgram` is not suitable as shorthand
 - `.exe` is considered not to be worth the extra memory consumption (an attr and a thunk for each package)

Middle ground seems to be an `exe` _function_:

```bash
#!${exe bash}
echo hello world
```

While it doesn't help with my Windows 95 LARP, it is similarly short and therefore usable as a shorthand notation rather than just a utility function for generic code.
