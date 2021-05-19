From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gvisor: Depends on Go 1.14
Date: Wed, 19 May 2021 12:35:45 +0000
Message-ID: <123601.c844062299@nixpkgs.nixlore.dev>
In-Reply-To: <123601@nixpkgs.nixlore.dev>
References: <123601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123601#issuecomment-844062299
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this issue is a little more nuanced than I initially thought.

Go 1.14 just doesn't build for me at all.

```
--- FAIL: TestChown (0.00 s)
  os_unix_test.go:58: gid: 100
  os_unix_test.go:70: groups: [ 65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 100 ]
  os_unix_test.go:73: chown /tmp/_Go_TestChown368184601 - 1 65534: chown /tmp/_Go_TestChown368184601: invalid argument
--- FAIL: TestFileChown (0.00s)
  os_unix_test.go:101: gid: 100
  os_unix_test.go:113: groups:  [65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 100]
  os_unix_test.go:116: fchown /tmp/_Go_TestFileChown977451428 -1 65534: chown /tmp/_Go_TestFileChown977451428: invalid argument
--- FAIL: TestLchown (0.00s)
  os_unix_test.go:153: gid: 100
  os_unix_test.go:168: groups:  [65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 65534 100]
  os_unix_test.go:171: lchown /tmp/_Go_TestLchown8193635072 -1 65534: lchown /tmp/_Go_TestLchown8193635072: invalid argument
FAIL
FAIL    os      1.112s
```

Go 1.15 and 1.16 also don't build but for different reasons.

```
ERROR: /build/source/pkg/tcpip/link/rawfile/BUILD:5:11: GoCompilePkg pkg/tcpip/link/rawfile/linux_amd64_pure_stripped/rawfile%/gvisor.dev/gvisor/pkg/tcpip/link/rawfile.a failed (Exit 1): builder failed: error executing command bazel-out/host/bin/external/go_sdk/builder compilepkg -sdk external/go_sdk -installsuffix linux_amd64 -src pkg/tcpip/link/rawfile/blockingpoll_noyield_unsafe.go -src ... (remaining 33 argument(s) skipped)
```

```
compilepkg: error running subcommand: exit status 2
/build/output/sandbox/linux-sandbox/619/execroot/__main__/pkg/tcpip/link/rawfile/rawfile_unsafe.go:137:10: undefined: BlockingPoll
/build/output/sandbox/linux-sandbox/619/execroot/__main__/pkg/tcpip/link/rawfile/rawfile_unsafe.go:159:10: undefined: BlockingPoll
/build/output/sandbox/linux-sandbox/619/execroot/__main__/pkg/tcpip/link/rawfile/rawfile_unsafe.go:189:14: undefined: BlockingPoll
```
