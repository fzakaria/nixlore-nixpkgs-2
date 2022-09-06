From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: fix uname.processor for powerpc and mips64
Date: Tue, 06 Sep 2022 22:51:56 +0000
Message-ID: <189967.c1238729085@nixpkgs.nixlore.dev>
In-Reply-To: <189967@nixpkgs.nixlore.dev>
References: <189967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189967#issuecomment-1238729085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally opened this PR before #189958 merged.  Now that that PR has merged, the motivation for this PR is much simpler: it makes `hostPlatform.uname.processor` match `uname -m`:

```
# uname -a
Linux talos 4.19.0-20-powerpc64le #1 SMP Debian 4.19.235-1 (2022-03-17) ppc64le GNU/Linux
# uname -m
ppc64le
```
