From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perl: 5.34.1 -> 5.36.0, perldevel: 5.35.9 -> 5.37.0, perl-cross: 31dac3e2 -> c8760457
Date: Mon, 08 Aug 2022 14:42:13 +0000
Message-ID: <176320.c1208221466@nixpkgs.nixlore.dev>
In-Reply-To: <176320@nixpkgs.nixlore.dev>
References: <176320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176320#issuecomment-1208221466
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(took me a few days to bisect) commit 20868cb2d07dffa645e736d676a1e8df3e082284 `perl: 5.34.1 -> 5.36.0` somehow broke `claws-mail` build on `staging` and `staging-next`:

```
$ nix build -f. -L claws-mail
...
claws-mail> In file included from perl_plugin.c:55:
claws-mail> perl_plugin.c: In function 'XS_ClawsMail_filter_init':
claws-mail> /nix/store/iiy452z89fpj7ky0i8fls6kh41k8qcg8-perl-5.36.0/lib/perl5/5.36.0/x86_64-linux-thread-multi/CORE/perl.h:760:25: error: expected expression before 'do'
claws-mail>   760 | #   define STMT_START   do
claws-mail>       |                         ^~
```

Might be some `#define` collision?
