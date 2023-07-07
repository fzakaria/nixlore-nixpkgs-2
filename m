From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.10.4_=E2=86=92_2.11.4?=
Date: Fri, 07 Jul 2023 06:24:56 +0000
Message-ID: <241700.c1624815511@nixpkgs.nixlore.dev>
In-Reply-To: <241700@nixpkgs.nixlore.dev>
References: <241700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241700#issuecomment-1624815511
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7d9be8a366921ed8193a4b58a8e8bde5f94daa1d `libxml2: 2.10.4 → 2.11.4` broke `librdf_raptor2` in `staging` as:

```
src/raptor_libxml.c:257:10: error: 'xmlEntity' {aka 'struct _xmlEntity'} has no member named 'checked'
```

It is already fixed upstream. Proposed possible `nixpkgs` fix as: https://github.com/NixOS/nixpkgs/pull/242012
