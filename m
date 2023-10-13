From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Fri, 13 Oct 2023 18:17:23 +0000
Message-ID: <257752.c1761974554@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1761974554
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a build using `6ab6577511e596fbbd5e9eb30bc3b45bde2c43e9`, but it fails on:

```
[  8%] Building CXX object dmlc-core/test/unittest/CMakeFiles/dmlc_unit_tests.dir/unittest_json.cc.o
[  9%] Building CXX object src/CMakeFiles/objxgboost.dir/collective/communicator.cc.o
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/c_api.cc:29:
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/../data/simple_dmatrix.h:16:
In file included from /tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/../data/gradient_index.h:19:
/tmp/nix-build-xgboost-2.0.0.drv-0/source/src/c_api/../data/../common/ref_resource_view.h:79:32: error: member reference base type 'Span' is not a structure or union
    return Span{data(), size()}.size_bytes();
           ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
```
When I free up from work, I'll start a 2.0.1 branch where it will be easier to share logs.
