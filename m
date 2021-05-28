From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: support JIT compilation for version >= 11
Date: Fri, 28 May 2021 20:58:01 +0000
Message-ID: <124804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124804
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

PostgreSQL (from 11 onwards AFAICT) supports JIT compilation of
(frequently used) queries. This should provide a speedup to some queries
where operations such as comparing rows is a bottleneck.

For JIT support we have to build PostgreSQL with with the --with-llvm
config flag and pass both clang and llvm into the build environment.
PostPostgreSQL then calls llvm-config to obtain the required compiler
flags.

###### Things done

- [x] compiled postgresl 11 with the feature
- [x] tested that JIT actually works
- [x] verify that all the postgresql version we provide still build

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124804
base-commit: e44cffca259d1c2a1520b26f677f9bbcd4101696
