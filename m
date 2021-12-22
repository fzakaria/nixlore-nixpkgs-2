From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Wed, 22 Dec 2021 03:15:28 +0000
Message-ID: <151484.c999252846@nixpkgs.nixlore.dev>
In-Reply-To: <151484@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#issuecomment-999252846
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it on my M1 with rosetta, the arm terminal is launched normally, the x86_64 terminal is launched by forcing rosetta:

| | arm Terminal | x86_64 Terminal |
| - | - | - |
| Apple uname | `arm`, `arm64` | `i386`, `x86_64`
| nixpkgs coreutils 8.32 | `arm64`, `arm64` | `arm64`, `arm64`
| nixpkgs coreutils 9.0 | `i386`, `x86_64` | `i386`, `x86_64`
| nixpkgs this PR | `i386`, `x86_64` | `i386`, `x86_64`

It looks like nixpkgs coreutils is not rosetta aware like apple's uname, regardless of the patch, that's strange since I see `sysctl hw.cputype` does return two different values, so if coreutils calls that it should get the different values.

I don't understand why it changed from arm to x86 when we upgraded coreutils, but it doesn't seem related to this PR.
