From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.ExomeDepth 1.1.15 : error: expected ';' before 'extern' in mathcalls.h
Date: Fri, 19 Aug 2022 03:13:51 +0000
Message-ID: <187113.c1220196596@nixpkgs.nixlore.dev>
In-Reply-To: <187113@nixpkgs.nixlore.dev>
References: <187113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187113#issuecomment-1220196596
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that took a while but it did isolate the issue to this commit:
```
commit 272fc53af162d1e4619d03987bc0701ec12d5df7
Author: Bernardo Meurer <bernardo@meurer.org>
Date:   Fri Jul 22 22:30:56 2022 -0700

    glibc: 2.34-210 -> 2.35-163
```
Looks like the package is not compatible with glibc 2.35.
