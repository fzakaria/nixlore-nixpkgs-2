From: "rbartlensky" <rbartlensky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackages: Fix postPatch phase.
Date: Tue, 05 Jan 2021 09:45:27 +0000
Message-ID: <89531.c754526919@nixpkgs.nixlore.dev>
In-Reply-To: <89531@nixpkgs.nixlore.dev>
References: <89531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89531#issuecomment-754526919
X-GitHub-Login: rbartlensky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Sorry for the confusion. I tested this and these are the results:
* before, if you specified a `postPatch = "patchShebangs ."`, you would get:
```
patchShebangs . cargoDepsLockfile=$NIX_BUILD_TOP/$cargoDepsCopy/Cargo.lock
srcLockfile=$NIX_BUILD_TOP/$sourceRoot/Cargo.lock
# <....>
```Notice that the user's postPatch is on the same line.
* With this PR you get:
```
patchShebangs . 
cargoDepsLockfile=$NIX_BUILD_TOP/$cargoDepsCopy/Cargo.lock
srcLockfile=$NIX_BUILD_TOP/$sourceRoot/Cargo.lock
# <...>
```
which is now correct.

I can also confirm that this PR fixes the issue correctly. Sorry for the confusion and late reply!
