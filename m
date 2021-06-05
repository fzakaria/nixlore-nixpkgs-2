From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.python-redis-lock: fix build on darwin
Date: Sat, 05 Jun 2021 21:32:18 +0000
Message-ID: <125460.c855298490@nixpkgs.nixlore.dev>
In-Reply-To: <125460@nixpkgs.nixlore.dev>
References: <125460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125460#issuecomment-855298490
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is a fundamental problem with the darwin sandbox, but this still fails for me when both packages (3.8 and 3.9) are built in parallel, because their test redis servers are competing for the same port number. They build successfully if built one after the other. Otherwise we get

```
 # Opening Unix socket: bind: Address already in use
```

This is on macos 10.15.
