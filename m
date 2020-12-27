From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monsoon: init at 0.6.0
Date: Sun, 27 Dec 2020 00:50:41 +0000
Message-ID: <107640.c751412150@nixpkgs.nixlore.dev>
In-Reply-To: <107640@nixpkgs.nixlore.dev>
References: <107640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107640#issuecomment-751412150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107640` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- monsoon
```
--- FAIL: TestRequestApply (0.00s)
    --- FAIL: TestRequestApply/#00 (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
    panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 15 [running]:
testing.tRunner.func1.1(0x13bfd80, 0xc0000638e0)
    testing/testing.go:1072 +0x30d
testing.tRunner.func1(0xc000158c00)
    testing/testing.go:1075 +0x41a
panic(0x13bfd80, 0xc0000638e0)
    runtime/panic.go:969 +0x1b9
net/http/httptest.newLocalListener(0x1010198, 0x20)
    net/http/httptest/server.go:71 +0x237
net/http/httptest.NewUnstartedServer(...)
    net/http/httptest/server.go:117
net/http/httptest.NewServer(0x14c14c0, 0xc00000fc80, 0x0)
    net/http/httptest/server.go:104 +0x27
github.com/RedTeamPentesting/monsoon/request.TestRequestApply.func2(0xc000158c00)
    github.com/RedTeamPentesting/monsoon/request/request_test.go:808 +0x325
testing.tRunner(0xc000158c00, 0xc00000fc40)
    testing/testing.go:1123 +0xef
created by testing.(*T).Run
    testing/testing.go:1168 +0x2b3
FAIL    github.com/RedTeamPentesting/monsoon/request    0.018s
FAIL
```
