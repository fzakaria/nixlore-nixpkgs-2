From: "AlekSi" <AlekSi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.9.2 -> 0.9.3
Date: Thu, 16 Mar 2023 15:15:55 +0000
Message-ID: <220997.c1472177334@nixpkgs.nixlore.dev>
In-Reply-To: <220997@nixpkgs.nixlore.dev>
References: <220997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220997#issuecomment-1472177334
X-GitHub-Login: AlekSi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, the best test could be something like `ferretdb --version | grep ${version}" (the binary panics if something required wasn't set during compilation).

Running "real" FerretDB tests requires a lot of things running the in the environment.

Other options could be to run `go test` with the `-short` flag, so the failing test is skipped, or for us to modify that test to try to locate the binary in other places (that's something that we don't really want to do).
