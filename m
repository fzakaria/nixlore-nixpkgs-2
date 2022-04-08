From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golint package doesn't build
Date: Fri, 08 Apr 2022 18:07:30 +0000
Message-ID: <167717.c1093150502@nixpkgs.nixlore.dev>
In-Reply-To: <167717@nixpkgs.nixlore.dev>
References: <167717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167717#issuecomment-1093150502
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what the issue is. `buildGoPackage` previously did not exclude `testdata`, while `buildGoModule` did. I added it to `buildGoPackage` as `testdata` as its ignored by the go tool too, from `go help test`:

> The go tool will ignore a directory named "testdata", making it available to hold ancillary data needed by the tests.

I can revert that bit, but would like a moment to see if I can fix it better instead.
