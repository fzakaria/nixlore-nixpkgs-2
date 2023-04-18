From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.27.1 -> 0.28.0
Date: Tue, 18 Apr 2023 12:32:25 +0000
Message-ID: <226846.c1513024094@nixpkgs.nixlore.dev>
In-Reply-To: <226846@nixpkgs.nixlore.dev>
References: <226846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226846#issuecomment-1513024094
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did a darwin build and there’s a test that’s failing due to network sandbox. I’ll look into it more later today. My first instinct is to disable the specific test on Darwin, but if anyone has better suggestions definitely open to them.

```
--- FAIL: TestThemeCollections (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 6 [running]:
testing.tRunner.func1.2({0x15d2240, 0xc000097cc0})
        testing/testing.go:1526 +0x24e
testing.tRunner.func1()
        testing/testing.go:1529 +0x39f
panic({0x15d2240, 0xc000097cc0})
        runtime/panic.go:884 +0x213
net/http/httptest.newLocalListener()
        net/http/httptest/server.go:71 +0xe9
net/http/httptest.NewUnstartedServer(...)
        net/http/httptest/server.go:119
net/http/httptest.NewServer({0x17a32e0?, 0xc0001ca840})
        net/http/httptest/server.go:106 +0x2d
kitty/tools/themes.TestThemeCollections(0xc0002101a0)
        kitty/tools/themes/collection_test.go:81 +0xb07
testing.tRunner(0xc0002101a0, 0x16fa758)
        testing/testing.go:1576 +0x10b
created by testing.(*T).Run
        testing/testing.go:1629 +0x3ea
FAIL    kitty/tools/themes      0.721s
```
