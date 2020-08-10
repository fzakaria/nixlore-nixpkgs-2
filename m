From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargoSha256 can't be matched
Date: Mon, 10 Aug 2020 17:02:14 +0000
Message-ID: <95087.c671473593@nixpkgs.nixlore.dev>
In-Reply-To: <95087@nixpkgs.nixlore.dev>
References: <95087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95087#issuecomment-671473593
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cargoSha256 represents the contents of the vendored libraries based on Cargo.lock, and the patch is changing the Cargo.lock, so cargo thinks it needs to pull new vendored libraries.

What you want is to change the cargo.lock before the vendored libraries are pulled down, to do this, change `patches` to `cargoPatches`, and it should work. The diff failed to apply, so I wasn't able to verify that it worked:
```
Hunk #7 FAILED at 97.
1 out of 59 hunks FAILED -- saving rejects to file Cargo.lock.rej
patching file Cargo.tom
```
