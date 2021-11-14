From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bsdiff: security and bug fixes
Date: Sun, 14 Nov 2021 16:43:46 +0000
Message-ID: <145955.c968325117@nixpkgs.nixlore.dev>
In-Reply-To: <145955@nixpkgs.nixlore.dev>
References: <145955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145955#issuecomment-968325117
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the patches cause two different build regressions on `aarch64-linux` and `*-darwin`.

darwin
```
bsdiff.c:242:52: error: use of undeclared identifier 'MAP_POPULATE'
        old = mmap(NULL, oldsize, PROT_READ, MAP_SHARED | MAP_POPULATE, fd, 0);
                                                          ^
bsdiff.c:265:52: error: use of undeclared identifier 'MAP_POPULATE'
        new = mmap(NULL, newsize, PROT_READ, MAP_SHARED | MAP_POPULATE, fd, 0);
                                                          ^
2 errors generated.
```
aarch64
```
bspatch.c: In function 'add_off_t':
bspatch.c:89:45: error: missing binary operator before token "("
   89 |     (defined(__has_builtin) && __has_builtin(__builtin_add_overflow))
      |                                             ^
```
