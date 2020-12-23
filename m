From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Wed, 23 Dec 2020 14:29:54 +0000
Message-ID: <93711.c750324571@nixpkgs.nixlore.dev>
In-Reply-To: <93711@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#issuecomment-750324571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 93711` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- step-ca

  1 package built:

- step-cli
```
--- FAIL: TestTLSALPN01Validate (0.00s)
    --- FAIL: TestTLSALPN01Validate/ok/timeout (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 226 [running]:
testing.tRunner.func1.1(0x473f620, 0xc000586630)
        testing/testing.go:1072 +0x30d
testing.tRunner.func1(0xc000103380)
        testing/testing.go:1075 +0x41a
panic(0x473f620, 0xc000586630)
        runtime/panic.go:969 +0x1b9
net/http/httptest.newLocalListener(0x47ca560, 0xc00058a2c0)
        net/http/httptest/server.go:71 +0x237
net/http/httptest.NewUnstartedServer(...)
        net/http/httptest/server.go:117
github.com/smallstep/certificates/acme.newTestTLSALPNServer(0x0, 0xc000103380, 0x0)
        github.com/smallstep/certificates/acme/challenge_test.go:1622 +0x45
github.com/smallstep/certificates/acme.TestTLSALPN01Validate.func4(0xc000103380, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, ...)
        github.com/smallstep/certificates/acme/challenge_test.go:1078 +0x329
github.com/smallstep/certificates/acme.TestTLSALPN01Validate.func16(0xc000103380)
        github.com/smallstep/certificates/acme/challenge_test.go:1591 +0x5a
testing.tRunner(0xc000103380, 0xc0005865c0)
        testing/testing.go:1123 +0xef
created by testing.(*T).Run
        testing/testing.go:1168 +0x2b3
FAIL    github.com/smallstep/certificates/acme  0.055s
FAIL
```
