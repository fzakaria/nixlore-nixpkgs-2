From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 17:32:14 +0000
Message-ID: <127863.c867823177@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867823177
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Packaging `qmk_firmware` and including `qmk` as a dependency for it. `qmk_firmware` should compile all of the firmwares by default, but it also should have an overridable attribute set.

It is unusual that the original source code would be compiled in its entirety. Even because there are entire sections of that huge tree that do not compile at all (the original nixpkgs expression removed them completely).
Further, the firmwares are efemeral: they are generated, flashed and discarded. Therefore it does not make sense so much sense to cache the results of this compilation (and I tell you, it is a big and sluggish compilation) inside `/nix/store/`. Packaging `qmk_firmware` this way is counterproductive.

Also, the README of QMK says that QMK can work with other trees besides the original QMK Firmware. Indeed, many custom keyboard and mouse distributors release their modified QMK trees without merging them directly into the original one.

For the reasons above I do not think a qmk_firmware package is a good approach.

> 
> This is also problematic because there will be inconsistency between `qmk_firmware` fork and build tools. It is because every time the fork is pulled from upstream, one should call `qmk setup` to update the build environment.

How do this affect `qmk_cli`?
