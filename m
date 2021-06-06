From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyads: 3.2.2 -> 3.3.7
Date: Sun, 06 Jun 2021 17:49:15 +0000
Message-ID: <125932.c855435991@nixpkgs.nixlore.dev>
In-Reply-To: <125932@nixpkgs.nixlore.dev>
References: <125932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125932#issuecomment-855435991
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is another case where the tests pass on macos as long as they're not run at the same time as another instance, exposing the weakness of sandboxing there. If e.g. the 3.8 and 3.9 packages are built in parallel they compete for the same port number and fail with:

```
>       self.server.bind((self.ip_address, self.port))
E       OSError: [Errno 48] Address already in use
```

One solution might be to fix it to choose a random port number in the tests.
