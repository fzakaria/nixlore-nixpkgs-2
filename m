From: "dbarrosop" <dbarrosop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urllib3 broken in darwin-aarch64
Date: Sun, 26 Jun 2022 05:44:50 +0000
Message-ID: <178954.c1166423002@nixpkgs.nixlore.dev>
In-Reply-To: <178954@nixpkgs.nixlore.dev>
References: <178954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178954#issuecomment-1166423002
X-GitHub-Login: dbarrosop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think this is a dupe. I understand the issue with pyoopenssl but urllib3 worked completely fine until the aforementioned commit was introduced, hence breaking urllib3. Now thousands of apps that worked completely fine are no longer available for M1.

> but one of its dependencies, pyopenssl, has no upstream support for m1 macs

That is not accurate, pyopenssl is an OPTIONAL dependency that isn’t part of the standard installation:

https://github.com/urllib3/urllib3/blob/main/pyproject.toml#L40

So the introduction of the dependency is artificial and broke urllib3 for M1 users.
