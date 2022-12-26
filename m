From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Mon, 26 Dec 2022 10:23:55 +0000
Message-ID: <207681.c1365065141@nixpkgs.nixlore.dev>
In-Reply-To: <207681@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1365065141
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case gccgo falls behind too much to build the latest go version, I see multiple ways to handle it:

- Just let it break; As long as we're just using it for native musl, anything is an improvement
- Keep the latest version that _can_ be built with gccgo around and lock `pkgsMusl.go` to that version.
- Backport patches to make the latest version build. These will appear rather quickly, since other distributions are using gccgo for bootstrapping go (Alpine, [spack](https://github.com/spack/spack/pull/30350))
- A go compiler build only takes few minutes, not hours. We could build gccgo 12 -> go 1.20 -> go 1.22. And I doubt that gccgo will fall behind by more than 4 versions
- Switch back to some other bootstrap option, like back to the upstream binaries (they can be used for musl with [gcompat](https://git.adelielinux.org/adelie/gcompat) if needed)

It seems that the Go team is also involved in the development of gccgo and issues and documentation related to gccgo are partially handled by the Go team as well.
https://github.com/golang/gofrontend
https://go.dev/doc/install/gccgo
https://go.dev/doc/install/source#bootstrapFromGccgo
