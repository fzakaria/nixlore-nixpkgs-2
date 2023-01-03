From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.49.0 -> 3.50.2
Date: Tue, 03 Jan 2023 13:57:19 +0000
Message-ID: <208870.c1369798367@nixpkgs.nixlore.dev>
In-Reply-To: <208870@nixpkgs.nixlore.dev>
References: <208870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208870#issuecomment-1369798367
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing some insights about how far I got.

After specifying the correct hash to pull from pulumi repo, the build fails, since some tests cannot pass.

```
--- FAIL: TestGoModEdits (0.00s)
    --- FAIL: TestGoModEdits/valid-module-name (0.00s)
        program_test.go:178: 
                Error Trace:    /build/source/pkg/testing/integration/program_test.go:178
                Error:          Received unexpected error:
                                no go.mod at directory, set the path to the module explicitly or place the dependency in the path specified by PULUMI_GO_DEP_ROOT or the default GOPATH: error reading go.mod at /build/go/src/github.com/pulumi/pulumi/sdk: open /build/go/src/github.com/pulumi/pulumi/sdk/go.mod: no such file or directory
                Test:           TestGoModEdits/valid-module-name
        program_test.go:179: 
                Error Trace:    /build/source/pkg/testing/integration/program_test.go:179
                Error:          Not equal: 
                                expected: "github.com/pulumi/pulumi/sdk/v3=/build/source/sdk"
                                actual  : ""
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -github.com/pulumi/pulumi/sdk/v3=/build/source/sdk
                                +
                Test:           TestGoModEdits/valid-module-name
    --- FAIL: TestGoModEdits/invalid-module-name (0.00s)
        program_test.go:176: 
                Error Trace:    /build/source/pkg/testing/integration/program_test.go:176
                Error:          Error "no go.mod at directory, set the path to the module explicitly or place the dependency in the path specified by PULUMI_GO_DEP_ROOT or the default GOPATH: error reading go.mod at /build/go/src/github.com/pulumi/pulumi/sdk: open /build/go/src/github.com/pulumi/pulumi/sdk/go.mod: no such file or directory" does not contain "found module github.com/pulumi/pulumi/sdk/v3, expected github.com/pulumi/pulumi/sdk/v2"
                Test:           TestGoModEdits/invalid-module-name
FAIL
FAIL    github.com/pulumi/pulumi/pkg/v3/testing/integration     0.029s
FAIL
error: builder for '/nix/store/fgs7icb4i70jfv1w516h2xhm0wxpfcsk-pulumi-3.50.2.drv' failed with exit code 1;
       last 10 log lines:
       >                                  +
       >              Test:           TestGoModEdits/valid-module-name
       >     --- FAIL: TestGoModEdits/invalid-module-name (0.00s)
       >         program_test.go:176:
       >               Error Trace:    /build/source/pkg/testing/integration/program_test.go:176
       >              Error:          Error "no go.mod at directory, set the path to the module explicitly or place the dependency in the path specified by PULUMI_GO_DEP_ROOT or the default GOPATH: error reading go.mod at /build/go/src/github.com/pulumi/pulumi/sdk: open /build/go/src/github.com/pulumi/pulumi/sdk/go.mod: no such file or directory" does not contain "found module github.com/pulumi/pulumi/sdk/v3, expected github.com/pulumi/pulumi/sdk/v2"
       >               Test:           TestGoModEdits/invalid-module-name
       > FAIL
       > FAIL  github.com/pulumi/pulumi/pkg/v3/testing/integration     0.029s
       > FAIL
       For full logs, run 'nix log /nix/store/fgs7icb4i70jfv1w516h2xhm0wxpfcsk-pulumi-3.50.2.drv'.
```

These tests were introduced recently in the newer version, to which I was trying to upgrade.
https://github.com/pulumi/pulumi/commit/6642fb5f1a407673872eeced96df6fc0af417431
