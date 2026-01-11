From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: make pkgsMusl a no-op
Date: Sun, 11 Jan 2026 23:58:30 +0000
Message-ID: <136549.c3736434397@nixpkgs.nixlore.dev>
In-Reply-To: <136549@nixpkgs.nixlore.dev>
References: <136549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136549#issuecomment-3736434397
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was looking through my old open PRs and discovered that this is *still* (!) an issue.

On master:

```
nix eval -f . pkgsStatic.pkgsMusl.stdenv.hostPlatform.isStatic                                                                                                                             
false
```

Rebased to fix conflicts, and simplified the patch a bit. There are no longer any assumptions about pkgsStatic using musl - the no-op overlay for pkgsMusl is only applied when `super'.stdenv.hostPlatform` is already Musl.

Would appreciate a review to fix this long-standing issue.
