From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_teleport:_6.1.3_=E2=86=92_6.2.3?=
Date: Mon, 21 Jun 2021 12:44:45 +0000
Message-ID: <126294.c865003069@nixpkgs.nixlore.dev>
In-Reply-To: <126294@nixpkgs.nixlore.dev>
References: <126294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126294#issuecomment-865003069
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing to build because the tests fail: https://hydra.nixos.org/build/145771855/nixlog/1

```
--- FAIL: TestResolveDefaultAddrTimeoutBeforeAllRacersLaunched (0.26s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: socket: too many open files [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: socket: too many open files

goroutine 188 [running]:
testing.tRunner.func1.2(0x28196c0, 0xc001b4a710)
        testing/testing.go:1143 +0x332
testing.tRunner.func1(0xc00047fb00)
        testing/testing.go:1146 +0x4b6
panic(0x28196c0, 0xc001b4a710)
        runtime/panic.go:965 +0x1b9
net/http/httptest.newLocalListener(0x4, 0xc000c46540)
        net/http/httptest/server.go:71 +0x23f
net/http/httptest.NewUnstartedServer(...)
        net/http/httptest/server.go:117
net/http/httptest.NewTLSServer(0x313a5c0, 0xc00073e070, 0xc001e97f10)
        net/http/httptest/server.go:189 +0x27
github.com/gravitational/teleport/tool/tsh.makeTestServer(0xc00047fb00, 0x313a5c0, 0xc00073e070, 0xc001e97f10)
        github.com/gravitational/teleport/tool/tsh/resolve_default_addr_test.go:78 +0x39
github.com/gravitational/teleport/tool/tsh.TestResolveDefaultAddrTimeoutBeforeAllRacersLaunched(0xc00047fb00)
        github.com/gravitational/teleport/tool/tsh/resolve_default_addr_test.go:244 +0xd8
testing.tRunner(0xc00047fb00, 0x2e2d708)
        testing/testing.go:1193 +0xef
created by testing.(*T).Run
        testing/testing.go:1238 +0x2b3
FAIL    github.com/gravitational/teleport/tool/tsh      13.604s
FAIL
```
