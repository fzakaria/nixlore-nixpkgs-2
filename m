From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: support JIT compilation for version >= 11
Date: Sun, 20 Jun 2021 19:25:38 +0000
Message-ID: <124804.c864600608@nixpkgs.nixlore.dev>
In-Reply-To: <124804@nixpkgs.nixlore.dev>
References: <124804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-864600608
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes they found a solution:
```
     # JIT is only supported on Linux, for now. (Darwin may build, but must be
     # tested).
     jitEnabled = atLeast "11" && enableJitSupport && deps.stdenv.isLinux;
```
