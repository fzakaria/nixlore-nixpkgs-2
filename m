From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: fix internal build version
Date: Sat, 06 Feb 2021 10:38:55 +0000
Message-ID: <112104.c774444354@nixpkgs.nixlore.dev>
In-Reply-To: <112104@nixpkgs.nixlore.dev>
References: <112104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112104#issuecomment-774444354
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong
There is still a mismatch between `buildFlagsArray` and `go build` command line

If I run `go build` manually:
1. `go build -ldflags='-X main.Build=${version}'  ./cmd/nebula` <-- this works
2. `go build -ldflags '-X main.Build=${version}'  ./cmd/nebula` <-- this works
3. `go build -ldflags= '-X main.Build=${version}' ./cmd/nebula` <-- fails with "flag provided but not defined: -X main.Build"

You did the fix by switching correct flags (1) to invalid (3)
That means `buildFlagsArray` gets passed to `go build` command line in damaged form, breaking good flags  and curing invalid flags.
