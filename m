From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 6.2.7 -> 6.2.8
Date: Sun, 01 Aug 2021 14:33:43 +0000
Message-ID: <131505.c890531357@nixpkgs.nixlore.dev>
In-Reply-To: <131505@nixpkgs.nixlore.dev>
References: <131505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131505#issuecomment-890531357
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
DEBU [TEST]      Waiting forever... tsh/resolve_default_addr_test.go:39
DEBU [TEST]      Waiting forever... tsh/resolve_default_addr_test.go:39
INFO [KEYGEN]    Stopping key precomputation routine. native/native.go:139
DEBU [CLIENT]    Client  is connecting to auth server on cluster "localhost". client/client.go:780
INFO [KEYGEN]    Stopping key precomputation routine. native/native.go:139
2021-08-01 14:31:53.106588 I | http: Accept error: accept tcp 127.0.0.1:35412: accept4: too many open files; retrying in 5ms
--- FAIL: TestResolveDefaultAddrTimeoutBeforeAllRacersLaunched (0.15s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: socket: too many open files [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: socket: too many open files

goroutine 147 [running]:
testing.tRunner.func1.2(0x2831e20, 0xc001401e50)
        testing/testing.go:1143 +0x332
testing.tRunner.func1(0xc000882f00)
        testing/testing.go:1146 +0x4b6
panic(0x2831e20, 0xc001401e50)
        runtime/panic.go:965 +0x1b9
net/http/httptest.newLocalListener(0x4, 0xc001f228a0)
        net/http/httptest/server.go:71 +0x23f
net/http/httptest.NewUnstartedServer(...)
        net/http/httptest/server.go:117
net/http/httptest.NewTLSServer(0x3157220, 0xc001094150, 0xc00039f260)
        net/http/httptest/server.go:189 +0x27
github.com/gravitational/teleport/tool/tsh.makeTestServer(0xc000882f00, 0x3157220, 0xc001094150, 0xc00039f260)
        github.com/gravitational/teleport/tool/tsh/resolve_default_addr_test.go:78 +0x39
github.com/gravitational/teleport/tool/tsh.TestResolveDefaultAddrTimeoutBeforeAllRacersLaunched(0xc000882f00)
        github.com/gravitational/teleport/tool/tsh/resolve_default_addr_test.go:244 +0xd8
testing.tRunner(0xc000882f00, 0x2e48af8)
        testing/testing.go:1193 +0xef
created by testing.(*T).Run
        testing/testing.go:1238 +0x2b3
FAIL    github.com/gravitational/teleport/tool/tsh      10.183s
```
