From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Wed, 31 Aug 2022 15:38:37 +0000
Message-ID: <188322.c1233102599@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1233102599
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using this patch on aarch64 results in an `invalid arch name '-arch arm64e'` error when building the scripting extension, similar to what was reported in [this discourse thread](https://discourse.nixos.org/t/nixpkgs-aarch64-darwin-build-m1-uses-wrong-old-clang-how-to-fix/18368/2). It looks like the version of Clang being used (clang-11) is too old to support arm64e

Ah, that's a great pointer!  I see that discourse thread just `substituteInPlaces` the `arm64e` architecture away, much like I do in this PR for `x86_64-darwin`. Maybe you could copy that line? Would be better to just use a more recent clang version though.

>  (which is weird to me, I thought the xcodebuild package wrapped around Xcode's clang?)


I believe it's because we're using `xcodebuild` from `xcbuild` instead of Xcode, because that isn't possible to provide purely. Looking at that projects homepage it appears its not been updated for a while, so it might ship with an older clang version? 

I'd try the following:
* Replace `stdenv` with `clang13Stdenv`, maybe `clang12Stdenv` if 13 doesn't work.
* Add this substitution so that we make sure to use our clang, and not the one from `xcrun`:
```shell
substituteInPlace makefile --replace "xcrun clang" "clang"
```
