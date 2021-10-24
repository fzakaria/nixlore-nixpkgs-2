From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_earthly:_0.5.22_=E2=86=92_0.5.24?=
Date: Sun, 24 Oct 2021 20:25:36 +0000
Message-ID: <142756.c950389363@nixpkgs.nixlore.dev>
In-Reply-To: <142756@nixpkgs.nixlore.dev>
References: <142756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142756#issuecomment-950389363
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only copying the relevant, failing test:

```
earthly> === RUN   TestBuildArgMatrix
earthly> --- FAIL: TestBuildArgMatrix (0.00s)
earthly> panic: runtime error: invalid memory address or nil pointer dereference [recovered]
earthly>        panic: runtime error: invalid memory address or nil pointer dereference
earthly> [signal SIGSEGV: segmentation violation code=0x1 addr=0x18 pc=0xf931d8]
earthly> goroutine 18 [running]:
earthly> testing.tRunner.func1.2(0x10a2ee0, 0x1aca680)
earthly>        testing/testing.go:1143 +0x332
earthly> testing.tRunner.func1(0xc000556900)
earthly>        testing/testing.go:1146 +0x4b6
earthly> panic(0x10a2ee0, 0x1aca680)
earthly>        runtime/panic.go:965 +0x1b9
earthly> github.com/earthly/earthly/cmd/earthly.(*earthlyApp).setupAndValidateAddresses(0xc000154900, 0xc00012c480, 0xcf7b06, 0x1ad9ae0)
earthly>        github.com/earthly/earthly/cmd/earthly/main.go:1101 +0xd18
earthly> github.com/earthly/earthly/cmd/earthly.TestBuildArgMatrix.func1(0xc00012c480, 0x2b, 0x58)
earthly>        github.com/earthly/earthly/cmd/earthly/settings_test.go:202 +0x65
earthly> github.com/urfave/cli/v2.(*App).RunContext(0xc0004dd860, 0x1395260, 0xc000044220, 0x1ae82d0, 0x1, 0x1, 0x0, 0x0)
earthly>        github.com/urfave/cli/v2@v2.3.0/app.go:300 +0x882
earthly> github.com/earthly/earthly/cmd/earthly.TestBuildArgMatrix(0xc000556900)
earthly>        github.com/earthly/earthly/cmd/earthly/settings_test.go:212 +0xccc
earthly> testing.tRunner(0xc000556900, 0x1273f68)
earthly>        testing/testing.go:1193 +0xef
earthly> created by testing.(*T).Run
earthly>        testing/testing.go:1238 +0x2b3
earthly> FAIL   github.com/earthly/earthly/cmd/earthly  0.015s
```
