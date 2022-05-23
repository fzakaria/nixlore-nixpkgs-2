From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 2.9.2 -> 2.12.2
Date: Mon, 23 May 2022 19:07:00 +0000
Message-ID: <173294.c1135038660@nixpkgs.nixlore.dev>
In-Reply-To: <173294@nixpkgs.nixlore.dev>
References: <173294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173294#issuecomment-1135038660
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I'm looking into this right now but I can't promise anything since I just don't have much time to dedicate to this right now :(

At first glance the path that Mockery is using in its tests doesn't exist in the build directory Nix uses.
```shell
$ ls /private/tmp/nix-build-go-mockery-2.12.2.drv-0/source/pkg/
compat_test.go  generator.go       mockery.go       outputter_test.go  walker.go
config/         generator_test.go  mockery_test.go  parse.go           walker_test.go
fixtures/       logging/           outputter.go     parse_test.go
```

Notice there's no
```
open /private/tmp/nix-build-go-mockery-2.12.2.drv-0/source/pkg/github.com/vektra/mockery/v2/pkg/fixtures: no such file or directory
```

in there.

UPDATE: Mockery uses `runtime.Caller` to figure out where to look for test data. In the builder this returns `github.com/vektra/mockery/v2/pkg/mockery_test.go` so this is something I'll have to look into.

UPDATE 2: I'm puzzled and I'll stop for now. I added a `debug.PrintStack()` and I get:
```
goroutine 1 [running, locked to thread]:
goroutine 1 [running, locked to thread]:
runtime/debug.Stack(0x140001e5b78, 0x100ae2870, 0x14000181450)
runtime/debug.Stack(0x140001e5b78, 0x100ae2870, 0x14000181450)
        runtime/debug/stack.go:24 +0x88
        runtime/debug/stack.go:24 +0x88
runtime/debug.PrintStack()
runtime/debug.PrintStack()
        runtime/debug/stack.go:16 +0x20
        runtime/debug/stack.go:16 +0x20
github.com/vektra/mockery/v2/pkg.init.0()
github.com/vektra/mockery/v2/pkg.init.0()
        github.com/vektra/mockery/v2/pkg/mockery_test.go:20 +0x134
        github.com/vektra/mockery/v2/pkg/mockery_test.go:20 +0x134
```

The weird thing is that, on the same machine, in a random work repo, inserting `debug.PrintStack()` gives me absolute file paths rather than, what appear to be, relative paths, as seen here. I don't know why that is, and if it's even correct.
