From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Wed, 19 Jan 2022 16:25:04 +0000
Message-ID: <152626.c1016637676@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1016637676
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the git repo and the tarball differ in that the tarball has the contents of the repo in a subdirectory `src/github.com/cockroachdb/cockroach/`, _but_ it also contains an additional top level `Makefile` with these contents:

```
$ cat cockroach-v21.2.4/Makefile 
export GOPATH = $(CURDIR)
export BUILDCHANNEL := source-archive

.PHONY: all build buildoss check clean install test
all build buildoss check clean install test:
        $(MAKE) -C src/github.com/cockroachdb/cockroach $@
```

So this is where it sets `GOPATH`. And maybe the inner `Makefile` gets confused when it's not called that way?
