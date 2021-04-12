From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navi: 2.14.0 -> 2.15.0
Date: Mon, 12 Apr 2021 16:41:58 +0000
Message-ID: <119056.c817960344@nixpkgs.nixlore.dev>
In-Reply-To: <119056@nixpkgs.nixlore.dev>
References: <119056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119056#issuecomment-817960344
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Darwin build got broken:

Result of `nixpkgs-review pr 119056` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- navi

due to:
```
       >   = note: ld: library not found for -liconv
       >           clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
@ryantm would it be possible to include a [commit that adds `iconv` to build inputs for Darwin](https://github.com/cust0dian/nixpkgs/commit/ea215b60788219cd8efca117bcf3342e3188c923) in this PR or should I submit it separately?

With that commit, I can build and run `navi` as expected:

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- navi
