From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving to Go 1.21 by default in nixpkgs
Date: Fri, 13 Oct 2023 12:21:54 +0000
Message-ID: <255907.c1761427235@nixpkgs.nixlore.dev>
In-Reply-To: <255907@nixpkgs.nixlore.dev>
References: <255907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255907#issuecomment-1761427235
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More and more packages are adopting buildGo121Package as it appears that 1.21 is being required by downstream packages.

Go 1.21 introduces the [`toolchain` directive](https://go.dev/doc/toolchain) to the `go.mod` and `go.work` files.
Go 1.20 and prior do not know about this directive. Therefore, they fail to compile.

I stumbled upon this when trying to update a Go application. I was searching for guidance on whether to patch out the `toolchain` directive or to explicitly require Go 1.21, but couldn't find any.
