From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] gatling: fix undefined reference to 'crypt'
Date: Thu, 01 Dec 2022 07:37:47 +0000
Message-ID: <203751.c1333332822@nixpkgs.nixlore.dev>
In-Reply-To: <203751@nixpkgs.nixlore.dev>
References: <203751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203751#issuecomment-1333332822
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   buildPhase = ''
    make gatling CFLAGS='-Og -g' LDFLAGS="-L ../libowfat -lowfat"
   '';
```
and then build with `enableDebugging`  
I blame enableDebugging not working by itself on the `LDFLAGS=-s...` in the Makefile but I didn't analyze this further.
