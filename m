From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Sat, 23 Oct 2021 07:18:31 +0000
Message-ID: <115406.c950109021@nixpkgs.nixlore.dev>
In-Reply-To: <115406@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-950109021
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left a comment in https://github.com/NixOS/nixpkgs/pull/141448#issuecomment-941894052 about this, basically I think non-reproducible bootstrap tools might be a no-go, and we're best off trying to generate bootstrap tools on hydra so there's no leap of faith for the tarball uploader.

This could mean either: 

* Build exotic platforms' native bootstrap tools on hydra using an emulator
* Fix or work around #113977 so we can use the existing cross-compiled bootstrap tools
