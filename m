From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 2.0.0 -> 2.1.0
Date: Fri, 25 Dec 2020 03:41:28 +0000
Message-ID: <107554.c751161096@nixpkgs.nixlore.dev>
In-Reply-To: <107554@nixpkgs.nixlore.dev>
References: <107554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107554#issuecomment-751161096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107554` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- grafana-loki
```
panic: foo
goroutine 62 [running]:
github.com/grafana/loki/pkg/util/server.onPanic(0x18bc120, 0x1acaa90, 0x0, 0x1fa076a)
    github.com/grafana/loki/pkg/util/server/recovery.go:41 +0x7b
github.com/grpc-ecosystem/go-grpc-middleware/recovery.WithRecoveryHandler.func1.1(0x1af4300, 0xc00003c1a0, 0x18bc120, 0x1acaa90, 0x476335, 0x184a2c3)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/options.go:33 +0x39
github.com/grpc-ecosystem/go-grpc-middleware/recovery.recoverFrom(0x1af4300, 0xc00003c1a0, 0x18bc120, 0x1acaa90, 0xc00011c550, 0x1fc12c0, 0x184a2c3)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/interceptors.go:52 +0x5a
github.com/grpc-ecosystem/go-grpc-middleware/recovery.UnaryServerInterceptor.func1.1(0x1af4300, 0xc00003c1a0, 0xc00011e088, 0xc000181f28)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/interceptors.go:26 +0x77
panic(0x18bc120, 0x1acaa90)
    runtime/panic.go:969 +0x1b9
github.com/grafana/loki/pkg/util/server.Test_onPanic.func3(0x1af4300, 0xc00003c1a0, 0x0, 0x0, 0xc000181ed8, 0x184a28b, 0x22bd338, 0xc00038c180)
    github.com/grafana/loki/pkg/util/server/recovery_test.go:32 +0x39
github.com/grpc-ecosystem/go-grpc-middleware/recovery.UnaryServerInterceptor.func1(0x1af4300, 0xc00003c1a0, 0x0, 0x0, 0x0, 0x1a308d8, 0x0, 0x0, 0x0, 0x0)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/interceptors.go:30 +0xbc
github.com/grafana/loki/pkg/util/server.Test_onPanic(0xc00038c180)
    github.com/grafana/loki/pkg/util/server/recovery_test.go:31 +0x2ce
testing.tRunner(0xc00038c180, 0x1a308e0)
    testing/testing.go:1123 +0xef
created by testing.(*T).Run
    testing/testing.go:1168 +0x2b3

goroutine 1 [chan receive]:
testing.(*T).Run(0xc00038c180, 0x19fb6c6, 0xc, 0x1a308e0, 0x1094701)
    testing/testing.go:1169 +0x2da
testing.runTests.func1(0xc000102780)
    testing/testing.go:1439 +0x78
testing.tRunner(0xc000102780, 0xc0002a7de0)
    testing/testing.go:1123 +0xef
testing.runTests(0xc0001173e0, 0x2006780, 0x3, 0x3, 0xbff175d6cd919a30, 0x8bb34e3527, 0x2017de0, 0x100f8d0)
    testing/testing.go:1437 +0x2fe
testing.(*M).Run(0xc000124280, 0x0)
    testing/testing.go:1345 +0x1eb
main.main()
    _testmain.go:47 +0x138
--- PASS: Test_onPanic (0.00s)
PASS
ok      github.com/grafana/loki/pkg/util/server 0.024s
?       github.com/grafana/loki/pkg/util/validation [no test files]
?       github.com/grafana/loki/tools   [no test files]
?       github.com/grafana/loki/tools/lambda-promtail/lambda-promtail   [no test files
``panic: foo
goroutine 62 [running]:
github.com/grafana/loki/pkg/util/server.onPanic(0x18bc120, 0x1acaa90, 0x0, 0x1fa076a)
    github.com/grafana/loki/pkg/util/server/recovery.go:41 +0x7b
github.com/grpc-ecosystem/go-grpc-middleware/recovery.WithRecoveryHandler.func1.1(0x1af4300, 0xc00003c1a0, 0x18bc120, 0x1acaa90, 0x476335, 0x184a2c3)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/options.go:33 +0x39
github.com/grpc-ecosystem/go-grpc-middleware/recovery.recoverFrom(0x1af4300, 0xc00003c1a0, 0x18bc120, 0x1acaa90, 0xc00011c550, 0x1fc12c0, 0x184a2c3)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/interceptors.go:52 +0x5a
github.com/grpc-ecosystem/go-grpc-middleware/recovery.UnaryServerInterceptor.func1.1(0x1af4300, 0xc00003c1a0, 0xc00011e088, 0xc000181f28)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/interceptors.go:26 +0x77
panic(0x18bc120, 0x1acaa90)
    runtime/panic.go:969 +0x1b9
github.com/grafana/loki/pkg/util/server.Test_onPanic.func3(0x1af4300, 0xc00003c1a0, 0x0, 0x0, 0xc000181ed8, 0x184a28b, 0x22bd338, 0xc00038c180)
    github.com/grafana/loki/pkg/util/server/recovery_test.go:32 +0x39
github.com/grpc-ecosystem/go-grpc-middleware/recovery.UnaryServerInterceptor.func1(0x1af4300, 0xc00003c1a0, 0x0, 0x0, 0x0, 0x1a308d8, 0x0, 0x0, 0x0, 0x0)
    github.com/grpc-ecosystem/go-grpc-middleware@v1.1.0/recovery/interceptors.go:30 +0xbc
github.com/grafana/loki/pkg/util/server.Test_onPanic(0xc00038c180)
    github.com/grafana/loki/pkg/util/server/recovery_test.go:31 +0x2ce
testing.tRunner(0xc00038c180, 0x1a308e0)
    testing/testing.go:1123 +0xef
created by testing.(*T).Run
    testing/testing.go:1168 +0x2b3

goroutine 1 [chan receive]:
testing.(*T).Run(0xc00038c180, 0x19fb6c6, 0xc, 0x1a308e0, 0x1094701)
    testing/testing.go:1169 +0x2da
testing.runTests.func1(0xc000102780)
    testing/testing.go:1439 +0x78
testing.tRunner(0xc000102780, 0xc0002a7de0)
    testing/testing.go:1123 +0xef
testing.runTests(0xc0001173e0, 0x2006780, 0x3, 0x3, 0xbff175d6cd919a30, 0x8bb34e3527, 0x2017de0, 0x100f8d0)
    testing/testing.go:1437 +0x2fe
testing.(*M).Run(0xc000124280, 0x0)
    testing/testing.go:1345 +0x1eb
main.main()
    _testmain.go:47 +0x138
--- PASS: Test_onPanic (0.00s)
PASS
ok      github.com/grafana/loki/pkg/util/server 0.024s
?       github.com/grafana/loki/pkg/util/validation [no test files]
?       github.com/grafana/loki/tools   [no test files]
?       github.com/grafana/loki/tools/lambda-promtail/lambda-promtail   [no test files
```
