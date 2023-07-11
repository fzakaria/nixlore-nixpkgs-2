From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal-cli: Fix Darwin builds with sandbox enabled
Date: Tue, 11 Jul 2023 17:53:04 +0000
Message-ID: <242721.c1631248410@nixpkgs.nixlore.dev>
In-Reply-To: <242721@nixpkgs.nixlore.dev>
References: <242721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242721#issuecomment-1631248410
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tctl` derivation seems to only need:
```
__darwinAllowLocalNetworking = true;
```
but the `tctl-next` derivation fails because a test tries to access `/etc/protocols`:
```
running tests
ok      github.com/temporalio/tctl/cli  0.657s
ok      github.com/temporalio/tctl/cli/headers  0.012s
ok      github.com/temporalio/tctl/cli/stringify        0.016s
ok      github.com/temporalio/tctl/cli/trace    0.012s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /private/tmp/nix-build-tctl-next-0.9.0.drv-1/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x784
FAIL    github.com/temporalio/cli/app   0.043s
FAIL
```
