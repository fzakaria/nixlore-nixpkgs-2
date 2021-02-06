From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Sat, 06 Feb 2021 10:40:54 +0000
Message-ID: <112054.c774444569@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-774444569
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not ignored in general for other packages i.e. glow:
>
> ```
> nix-shell -p glow --run 'glow --version'
> ```
No, this is not a `nebula` derivation bug, `nebula` is just a symptom
If another package works that means it might have a workaround for the bug like one you did in #112104

There is still a mismatch between `buildFlagsArray` and `go build` command line

If I run `go build` manually:
1. `go build -ldflags='-X main.Build=${version}'  ./cmd/nebula` <-- this works
2. `go build -ldflags '-X main.Build=${version}'  ./cmd/nebula` <-- this works
3. `go build -ldflags= '-X main.Build=${version}' ./cmd/nebula` <-- fails with "flag provided but not defined: -X main.Build"

You did the #112104 fix by switching correct flags (1) to invalid (3)
That means `buildFlagsArray` gets passed to `go build` command line in damaged form, breaking good flags  and curing invalid flags.
