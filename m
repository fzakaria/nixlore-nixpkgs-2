From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Fri, 12 May 2023 03:49:52 +0000
Message-ID: <197478.c1545067659@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1545067659
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think that's a good idea. I'd've done it sooner but I had some urgent IRL stuff going on. Anyway, I just finished bisecting now.

`git bisect log`
```
git bisect start '--term-new=fixed' '--term-old=unfixed'
# status: waiting for both good and bad commits
# fixed: [a0527721cf656e1eaef11f51ab672ea3268ce3c7] Merge pull request #230902 from Aleksanaa/hcledit
git bisect fixed a0527721cf656e1eaef11f51ab672ea3268ce3c7
# status: waiting for good commit(s), bad commit known
# unfixed: [edee331bc786997a0d47fff9fccdcb3895afae69] Merge pull request #217522 from r-ryantm/auto-update/rtsp-simple-server
git bisect unfixed edee331bc786997a0d47fff9fccdcb3895afae69
# fixed: [b5f452b688cf54dbe12588563838387a03b8a4a1] Merge staging-next into staging
git bisect fixed b5f452b688cf54dbe12588563838387a03b8a4a1
# unfixed: [daed54a9d4c287fbf0940510927d23913922fe2e] Merge pull request #221138 from fabaff/sshfs
git bisect unfixed daed54a9d4c287fbf0940510927d23913922fe2e
# unfixed: [dc400218aa3aebb0908c4a7b1b7e25155242cf00] Merge pull request #222446 from figsoda/nix-init
git bisect unfixed dc400218aa3aebb0908c4a7b1b7e25155242cf00
# unfixed: [8c4c762da229b5f7c83e3946eab8875df9dd88c6] lighttpd: Disable tests for DES and MD5
git bisect unfixed 8c4c762da229b5f7c83e3946eab8875df9dd88c6
# unfixed: [dcd028c9e01b51caee8cda37b231c36b64af7d42] Merge pull request #222998 from viraptor/livepeer-darwin
git bisect unfixed dcd028c9e01b51caee8cda37b231c36b64af7d42
# unfixed: [5d9c49eedc3227f9cca32a3ea5ec351740ef0960] Merge pull request #223884 from fabaff/peaqevcore-bump
git bisect unfixed 5d9c49eedc3227f9cca32a3ea5ec351740ef0960
# unfixed: [0553481d359d129f8839fa870b516aba2a6e0fd6] Merge pull request #224031 from r-ryantm/auto-update/python310Packages.timezonefinder
git bisect unfixed 0553481d359d129f8839fa870b516aba2a6e0fd6
# fixed: [80563f40314a890ee0c9a4957a663dd2bc1f7585] Merge staging-next into staging
git bisect fixed 80563f40314a890ee0c9a4957a663dd2bc1f7585
# fixed: [c81880f0a497d99661895a99cb413f5f783843f9] Merge #221422: dbus: 1.14.4 -> 1.14.6
git bisect fixed c81880f0a497d99661895a99cb413f5f783843f9
# fixed: [1d9429faa0c864cae4e4f366818d47b18c32234e] polkit: move test-only deps to nativeCheckInputs
git bisect fixed 1d9429faa0c864cae4e4f366818d47b18c32234e
# unfixed: [a0537d633fdbd90f26808df5ca0a890cb4d6ebdf] apple_sdk_11_0: simplify SDK unpacking
git bisect unfixed a0537d633fdbd90f26808df5ca0a890cb4d6ebdf
# fixed: [00623e191a042012068a29f93cb1d4ac635b5a38] Merge staging-next into staging
git bisect fixed 00623e191a042012068a29f93cb1d4ac635b5a38
# fixed: [d681bc866130f10211cb8ba33d4826de5f023f3d] Merge staging-next into staging
git bisect fixed d681bc866130f10211cb8ba33d4826de5f023f3d
# fixed: [7d23bdd221d219087f07e83b8486d0e93e625543] Merge pull request #221413 from alyssais/rustc-musl
git bisect fixed 7d23bdd221d219087f07e83b8486d0e93e625543
# fixed: [470e6130b347c5aabc63cd6600ba78fa909e8e2a] rust: fix overriding rust flags on musl
git bisect fixed 470e6130b347c5aabc63cd6600ba78fa909e8e2a
# first fixed commit: [470e6130b347c5aabc63cd6600ba78fa909e8e2a] rust: fix overriding rust flags on musl
```
TL;DR: 470e6130b347c5aabc63cd6600ba78fa909e8e2a is the first fixed commit (AKA https://github.com/NixOS/nixpkgs/pull/221413)

Looks like I didn't screw up my bisection this time, lol
