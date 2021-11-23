From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifiedpush-common-proxies: 1.0.0 -> 1.1.0
Date: Tue, 23 Nov 2021 03:52:27 +0000
Message-ID: <147078.c976148729@nixpkgs.nixlore.dev>
In-Reply-To: <147078@nixpkgs.nixlore.dev>
References: <147078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147078#issuecomment-976148729
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 147078` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- unifiedpush-common-proxies

Fails on darwin with sandbox enabled:

Full log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/9byjspd94y4l0cw1nxakz4jfp5j1qhqv-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage .
internal/unsafeheader
internal/race
unicode/utf8
runtime/internal/sys
unicode
encoding
internal/cpu
sync/atomic
runtime/internal/atomic
math/bits
runtime/internal/math
unicode/utf16
internal/nettrace
container/list
crypto/internal/subtle
crypto/subtle
vendor/golang.org/x/crypto/cryptobyte/asn1
vendor/golang.org/x/crypto/internal/subtle
runtime/cgo
internal/bytealg
math
runtime
internal/reflectlite
sync
internal/singleflight
internal/testlog
math/rand
errors
sort
internal/oserror
path
vendor/golang.org/x/net/dns/dnsmessage
io
strconv
syscall
hash
crypto/internal/randutil
bytes
strings
crypto/hmac
hash/crc32
vendor/golang.org/x/crypto/hkdf
vendor/golang.org/x/text/transform
bufio
crypto/rc4
crypto
regexp/syntax
reflect
regexp
internal/syscall/execenv
internal/syscall/unix
time
context
io/fs
internal/poll
internal/fmtsort
encoding/binary
crypto/x509/internal/macos
os
encoding/base64
crypto/sha1
crypto/sha512
crypto/cipher
crypto/sha256
crypto/md5
crypto/ed25519/internal/edwards25519
encoding/pem
vendor/golang.org/x/crypto/poly1305
crypto/des
crypto/aes
vendor/golang.org/x/crypto/chacha20
os/signal
path/filepath
vendor/golang.org/x/sys/cpu
vendor/golang.org/x/net/route
fmt
io/ioutil
vendor/golang.org/x/crypto/chacha20poly1305
net
encoding/hex
flag
net/url
vendor/golang.org/x/crypto/curve25519
compress/flate
encoding/json
math/big
log
vendor/golang.org/x/text/unicode/norm
vendor/golang.org/x/net/http2/hpack
vendor/golang.org/x/text/unicode/bidi
mime
mime/quotedprintable
net/http/internal
github.com/caarlos0/env/v6
compress/gzip
github.com/pkg/errors
vendor/golang.org/x/text/secure/bidirule
encoding/gob
github.com/komkom/toml/internal
github.com/karmanyaahm/up_rewrite/utils
github.com/komkom/toml
vendor/golang.org/x/net/idna
crypto/dsa
crypto/rand
encoding/asn1
crypto/elliptic
github.com/patrickmn/go-cache
crypto/ed25519
crypto/rsa
crypto/x509/pkix
vendor/golang.org/x/crypto/cryptobyte
crypto/ecdsa
vendor/golang.org/x/net/http/httpproxy
net/textproto
crypto/x509
vendor/golang.org/x/net/http/httpguts
mime/multipart
crypto/tls
net/http/httptrace
net/http
github.com/karmanyaahm/up_rewrite/gateway
github.com/karmanyaahm/up_rewrite/rewrite
github.com/hakobe/paranoidhttp
github.com/karmanyaahm/up_rewrite/config
github.com/karmanyaahm/up_rewrite
Building subPackage ./config
Building subPackage ./gateway
Building subPackage ./rewrite
Building subPackage ./utils
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestRewriteProxies
=== RUN   TestRewriteProxies/TestFCM
    suite.go:63: test panicked: runtime error: invalid memory address or nil pointer dereference
        goroutine 21 [running]:
        runtime/debug.Stack(0xc0000605e8, 0x1453320, 0x178c620)
        	runtime/debug/stack.go:24 +0x9f
        github.com/stretchr/testify/suite.failOnPanic(0xc00019c780)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:63 +0x5b
        panic(0x1453320, 0x178c620)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.(*Server).Close(0x0)
        	net/http/httptest/server.go:201 +0x4e
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).TearDownTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:46 +0x2f
        github.com/stretchr/testify/suite.Run.func1.1(0xc000198550, 0xc00019c780, 0x1404051, 0x7, 0x0, 0x0, 0x1551e80, 0xc0002565a0, 0xc0002565a0, 0xc0001991b8, ...)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:141 +0x103
        panic(0x1436160, 0xc000250c10)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.newLocalListener(0x100fc78, 0x10)
        	net/http/httptest/server.go:71 +0x23f
        net/http/httptest.NewUnstartedServer(...)
        	net/http/httptest/server.go:117
        net/http/httptest.NewServer(0x15461c0, 0xc000250be0, 0xc000060cf8)
        	net/http/httptest/server.go:104 +0x27
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).SetupTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:34 +0x6b
        github.com/stretchr/testify/suite.Run.func1(0xc00019c780)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:148 +0x66f
        testing.tRunner(0xc00019c780, 0xc0001cc3f0)
        	testing/testing.go:1193 +0xef
        created by testing.(*T).Run
        	testing/testing.go:1238 +0x2b3
=== RUN   TestRewriteProxies/TestGotify
    suite.go:63: test panicked: runtime error: invalid memory address or nil pointer dereference
        goroutine 22 [running]:
        runtime/debug.Stack(0xc0000605e8, 0x1453320, 0x178c620)
        	runtime/debug/stack.go:24 +0x9f
        github.com/stretchr/testify/suite.failOnPanic(0xc00019ca80)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:63 +0x5b
        panic(0x1453320, 0x178c620)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.(*Server).Close(0x0)
        	net/http/httptest/server.go:201 +0x4e
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).TearDownTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:46 +0x2f
        github.com/stretchr/testify/suite.Run.func1.1(0xc000198550, 0xc00019ca80, 0x1407e5d, 0xa, 0x0, 0x0, 0x1551e80, 0xc0002565a0, 0xc0002565a0, 0xc0001991d0, ...)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:141 +0x103
        panic(0x1436160, 0xc000250ce0)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.newLocalListener(0x100fc78, 0x10)
        	net/http/httptest/server.go:71 +0x23f
        net/http/httptest.NewUnstartedServer(...)
        	net/http/httptest/server.go:117
        net/http/httptest.NewServer(0x15461c0, 0xc000250cb0, 0xc00004ecf8)
        	net/http/httptest/server.go:104 +0x27
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).SetupTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:34 +0x6b
        github.com/stretchr/testify/suite.Run.func1(0xc00019ca80)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:148 +0x66f
        testing.tRunner(0xc00019ca80, 0xc0001cc480)
        	testing/testing.go:1193 +0xef
        created by testing.(*T).Run
        	testing/testing.go:1238 +0x2b3
=== RUN   TestRewriteProxies/TestMatrixResp
    suite.go:63: test panicked: runtime error: invalid memory address or nil pointer dereference
        goroutine 23 [running]:
        runtime/debug.Stack(0xc0000605e8, 0x1453320, 0x178c620)
        	runtime/debug/stack.go:24 +0x9f
        github.com/stretchr/testify/suite.failOnPanic(0xc00019cc00)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:63 +0x5b
        panic(0x1453320, 0x178c620)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.(*Server).Close(0x0)
        	net/http/httptest/server.go:201 +0x4e
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).TearDownTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:46 +0x2f
        github.com/stretchr/testify/suite.Run.func1.1(0xc000198550, 0xc00019cc00, 0x140daca, 0xe, 0x0, 0x0, 0x1551e80, 0xc0002565a0, 0xc0002565a0, 0xc0001991e8, ...)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:141 +0x103
        panic(0x1436160, 0xc000250db0)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.newLocalListener(0x100fc78, 0x10)
        	net/http/httptest/server.go:71 +0x23f
        net/http/httptest.NewUnstartedServer(...)
        	net/http/httptest/server.go:117
        net/http/httptest.NewServer(0x15461c0, 0xc000250d80, 0xc00004ecf8)
        	net/http/httptest/server.go:104 +0x27
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).SetupTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:34 +0x6b
        github.com/stretchr/testify/suite.Run.func1(0xc00019cc00)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:148 +0x66f
        testing.tRunner(0xc00019cc00, 0xc0001cc510)
        	testing/testing.go:1193 +0xef
        created by testing.(*T).Run
        	testing/testing.go:1238 +0x2b3
=== RUN   TestRewriteProxies/TestMatrixSend
    suite.go:63: test panicked: runtime error: invalid memory address or nil pointer dereference
        goroutine 24 [running]:
        runtime/debug.Stack(0xc0000605e8, 0x1453320, 0x178c620)
        	runtime/debug/stack.go:24 +0x9f
        github.com/stretchr/testify/suite.failOnPanic(0xc00019cd80)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:63 +0x5b
        panic(0x1453320, 0x178c620)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.(*Server).Close(0x0)
        	net/http/httptest/server.go:201 +0x4e
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).TearDownTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:46 +0x2f
        github.com/stretchr/testify/suite.Run.func1.1(0xc000198550, 0xc00019cd80, 0x140dadb, 0xe, 0x0, 0x0, 0x1551e80, 0xc0002565a0, 0xc0002565a0, 0xc000199200, ...)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:141 +0x103
        panic(0x1436160, 0xc000250e80)
        	runtime/panic.go:965 +0x1b9
        net/http/httptest.newLocalListener(0x100fc78, 0x10)
        	net/http/httptest/server.go:71 +0x23f
        net/http/httptest.NewUnstartedServer(...)
        	net/http/httptest/server.go:117
        net/http/httptest.NewServer(0x15461c0, 0xc000250e50, 0xc00004ecf8)
        	net/http/httptest/server.go:104 +0x27
        github.com/karmanyaahm/up_rewrite.(*RewriteTests).SetupTest(0xc00019e460)
        	github.com/karmanyaahm/up_rewrite/main_test.go:34 +0x6b
        github.com/stretchr/testify/suite.Run.func1(0xc00019cd80)
        	github.com/stretchr/testify@v1.7.0/suite/suite.go:148 +0x66f
        testing.tRunner(0xc00019cd80, 0xc0001cc5a0)
        	testing/testing.go:1193 +0xef
        created by testing.(*T).Run
        	testing/testing.go:1238 +0x2b3
--- FAIL: TestRewriteProxies (0.00s)
    --- FAIL: TestRewriteProxies/TestFCM (0.00s)
    --- FAIL: TestRewriteProxies/TestGotify (0.00s)
    --- FAIL: TestRewriteProxies/TestMatrixResp (0.00s)
    --- FAIL: TestRewriteProxies/TestMatrixSend (0.00s)
=== RUN   TestCheckRewriteProxy
--- FAIL: TestCheckRewriteProxy (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
	panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 25 [running]:
testing.tRunner.func1.2(0x1436160, 0xc000250f40)
	testing/testing.go:1143 +0x332
testing.tRunner.func1(0xc00019cf00)
	testing/testing.go:1146 +0x4b6
panic(0x1436160, 0xc000250f40)
	runtime/panic.go:965 +0x1b9
net/http/httptest.newLocalListener(0x100fc78, 0x10)
	net/http/httptest/server.go:71 +0x23f
net/http/httptest.NewUnstartedServer(...)
	net/http/httptest/server.go:117
net/http/httptest.NewServer(0x15461c0, 0xc000250f10, 0x247e13c30c73f)
	net/http/httptest/server.go:104 +0x27
github.com/karmanyaahm/up_rewrite.TestCheckRewriteProxy(0xc00019cf00)
	github.com/karmanyaahm/up_rewrite/version_test.go:26 +0xc5
testing.tRunner(0xc00019cf00, 0x14e1270)
	testing/testing.go:1193 +0xef
created by testing.(*T).Run
	testing/testing.go:1238 +0x2b3
FAIL	github.com/karmanyaahm/up_rewrite	0.018s
FAIL

```
