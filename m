From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coredns: 1.11.0 -> 1.11.1
Date: Tue, 22 Aug 2023 22:14:39 +0000
Message-ID: <250749.c1688998312@nixpkgs.nixlore.dev>
In-Reply-To: <250749@nixpkgs.nixlore.dev>
References: <250749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250749#issuecomment-1688998312
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250749` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- coredns
- coredns.man
- kuma
- kuma-experimental

actually darwin was broken since 1.11.0 upgrade

here is build failure
```
error: builder for '/nix/store/5cif8s68wvbdaazfrlf238fdnsymcbvg-coredns-1.11.1.drv' failed with exit code 1;
       last 10 log lines:
       > ok      github.com/coredns/coredns/plugin/dnssec        0.021s
       > --- FAIL: TestTransport (0.00s)
       >     io_test.go:53: Cannot start listener: listen tcp :0: bind: operation not permitted
       > --- FAIL: TestRace (0.00s)
       >     io_test.go:81: Cannot start listener: listen tcp :0: bind: operation not permitted
       > --- FAIL: TestReconnect (0.00s)
       >     io_test.go:114: Cannot start listener: listen tcp :0: bind: operation not permitted
       > FAIL
       > FAIL       github.com/coredns/coredns/plugin/dnstap        0.032s
       > FAIL
       For full logs, run 'nix log /nix/store/5cif8s68wvbdaazfrlf238fdnsymcbvg-coredns-1.11.1.drv'.
```
