From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.7.0
Date: Tue, 17 May 2022 07:51:29 +0000
Message-ID: <173027.r974997408@nixpkgs.nixlore.dev>
In-Reply-To: <173027@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027#pullrequestreview-974997408
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I *prefer* having the checks, it's additional confidence for a tiny build time increase.
Without the tests I wouldn't have noticed that notary is fundamentally broken when built with go 1.15 and higher.
But either way I don't care if we have them disabled.

Notary **must** be updated to this commit or earlier https://github.com/notaryproject/notary/commit/ca095023296d2d710ad9c6dec019397d46bf8576 (19 Oct 2021)

I can not budge on this

```
panic: crypto/hmac: hash generation function does not produce unique values [recovered]
	panic: crypto/hmac: hash generation function does not produce unique values

goroutine 34 [running]:
testing.tRunner.func1.2({0x85c900, 0x9503b0})
	/nix/store/sh0x9kihzkdz15x18ldg989pf29m4nm7-go-1.17.9/share/go/src/testing/testing.go:1209 +0x24e
testing.tRunner.func1()
	/nix/store/sh0x9kihzkdz15x18ldg989pf29m4nm7-go-1.17.9/share/go/src/testing/testing.go:1212 +0x218
panic({0x85c900, 0x9503b0})
	/nix/store/sh0x9kihzkdz15x18ldg989pf29m4nm7-go-1.17.9/share/go/src/runtime/panic.go:1038 +0x215
crypto/hmac.New(0xc0001136c8, {0xc000243cc0, 0xc, 0x10})
	/nix/store/sh0x9kihzkdz15x18ldg989pf29m4nm7-go-1.17.9/share/go/src/crypto/hmac/hmac.go:143 +0x292
github.com/dvsekhvalnov/jose2go/kdf.DerivePBKDF2({0xc000243cc0, 0x3, 0xc000113808}, {0xc000234990, 0x1f, 0x30}, 0x1dfb501606057605, 0x80, {0x962f80, 0xc000026a80})
	/home/jk/go/pkg/mod/github.com/dvsekhvalnov/jose2go@v0.0.0-20170216131308-f21a8cedbbae/kdf/pbkdf2.go:15 +0xb9
github.com/dvsekhvalnov/jose2go.(*Pbse2HmacAesKW).WrapNewKey(0xc00000e0d8, 0xc000108ed0, {0x85c900, 0xc000253190}, 0x1c)
	/home/jk/go/pkg/mod/github.com/dvsekhvalnov/jose2go@v0.0.0-20170216131308-f21a8cedbbae/pbse2_hmac_aeskw.go:50 +0x339
github.com/dvsekhvalnov/jose2go.encrypt({0xc000026a00, 0x79, 0x80}, 0x3, {0x85c900, 0xc000253190})
	/home/jk/go/pkg/mod/github.com/dvsekhvalnov/jose2go@v0.0.0-20170216131308-f21a8cedbbae/jose.go:308 +0x1af
github.com/dvsekhvalnov/jose2go.EncryptBytes({0xc000026a00, 0x79, 0x80}, {0x8d82cf, 0x12}, {0x8d37d3, 0x7}, {0x85c900, 0xc000253190}, {0x0, ...})
	/home/jk/go/pkg/mod/github.com/dvsekhvalnov/jose2go@v0.0.0-20170216131308-f21a8cedbbae/jose.go:225 +0x3a5
github.com/dvsekhvalnov/jose2go.Encrypt(...)
	/home/jk/go/pkg/mod/github.com/dvsekhvalnov/jose2go@v0.0.0-20170216131308-f21a8cedbbae/jose.go:190
github.com/theupdateframework/notary/signer/keydbstore.(*SQLKeyDBStore).AddKey(0xc000166540, {0x8d4ba8, 0x9}, {0x8d27d4, 0x3}, {0x964850, 0xc000207a00})
	/tmp/notary/signer/keydbstore/sql_keydbstore.go:80 +0x155
github.com/theupdateframework/notary/signer/keydbstore.testKeyCanOnlyBeAddedOnce(0x503373, {0x9647b0, 0xc000166540})
	/tmp/notary/signer/keydbstore/keydbstore_test.go:47 +0x12a
github.com/theupdateframework/notary/signer/keydbstore.TestSQLKeyCanOnlyBeAddedOnce(0x0)
	/tmp/notary/signer/keydbstore/sql_keydbstore_test.go:99 +0x74
testing.tRunner(0xc00024eea0, 0x8f37d8)
	/nix/store/sh0x9kihzkdz15x18ldg989pf29m4nm7-go-1.17.9/share/go/src/testing/testing.go:1259 +0x102
created by testing.(*T).Run
	/nix/store/sh0x9kihzkdz15x18ldg989pf29m4nm7-go-1.17.9/share/go/src/testing/testing.go:1306 +0x35a
```

See also:

https://github.com/dvsekhvalnov/jose2go/issues/26

https://github.com/dvsekhvalnov/jose2go/pull/27

https://github.com/docker/notary-official-images/issues/25

https://github.com/notaryproject/notary/issues/1602

The fix to jose2go is from [1 Sep 2020](https://github.com/dvsekhvalnov/jose2go/pull/27#issue-690050015) which is several months *before* 0.7.0 was tagged ([14 Jan 2021](https://github.com/notaryproject/notary/tags)) but they just didn't update their dependencies

The only way to avoid this panic is to compile the tagged notary with go **1.14** which is not happening, so we need that commit "Update to Go 1.16.9 and bump joes2go" and I tried cherry-picking the commit but that didn't work.
