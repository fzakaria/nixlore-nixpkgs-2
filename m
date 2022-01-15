From: "devins2518" <devins2518@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.diskdev_cmds: fix build on m1 by bumping xnu version
Date: Sat, 15 Jan 2022 15:36:40 +0000
Message-ID: <155077.c1013702661@nixpkgs.nixlore.dev>
In-Reply-To: <155077@nixpkgs.nixlore.dev>
References: <155077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155077#issuecomment-1013702661
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl can you check if its fixed for x86_64-darwin? It still fails on aarch64-darwin with the error message
```
clang-11: error: invalid arch name '-arch arm64e'
mig: fatal: "<no name yet>", line -1: no SubSystem declaration
```
[The arch was merged on Dec 3, 2020](https://reviews.llvm.org/rGf77c948d56b09b839262e258af5c6ad701e5b168), while clang 11.1 was released on [Feb 25, 2021](https://releases.llvm.org).
