From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7-rc-2 -> 7, bumping latest 6.8.3 -> 7
Date: Tue, 13 Apr 2021 21:40:03 +0000
Message-ID: <119352.c819072004@nixpkgs.nixlore.dev>
In-Reply-To: <119352@nixpkgs.nixlore.dev>
References: <119352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119352#issuecomment-819072004
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I took a look at the failures and filed issues.

### `frostwire`

Offending line: https://github.com/frostwire/frostwire/blob/frostwire-desktoap-6.6.7-build-529/common/dependencies.gradle#L2

This will likely go away once Frostbite is updated to a more recent version. Didn't bisect, but the error will not occur on their latest development version, and Nixpkgs lags behind quite a bit.

### `ma1sd`

https://github.com/ma1uta/ma1sd/issues/91

### `mxisd`

Offending line: https://github.com/kamax-matrix/mxisd/blob/6e9601cb3a18281857c3cefd20ec773023b577d2/build.gradle#L91

Same story, since `ma1sd` is a fork of `mxisd`. But `mxisd` [is EOL](https://github.com/kamax-matrix/mxisd/blob/master/EOL.md#end-of-life-notice).

PR to remove: #119372 

### `scenebuilder`
https://github.com/gluonhq/scenebuilder/issues/356

### `shattered-pixel-dungeon`
https://github.com/00-Evan/shattered-pixel-dungeon/issues/678
