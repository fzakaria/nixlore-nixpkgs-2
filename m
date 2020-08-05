From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Wed, 05 Aug 2020 01:22:47 +0000
Message-ID: <94637.c668916865@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-668916865
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this looks like the default native-compilation `$PATH` that gets set uses the binutils-wrapper `ld`, which exists, but the *wrapped* `ld` doesn't: there's actually a comment about it [in the darwin binutils wrappers](https://github.com/nixos/nixpkgs/blob/1083b435565b0ea0547f270c42277882a514110f/pkgs/os-specific/darwin/binutils/default.nix#L26). I'm not sure what to do about this, or where this comes from (and why AOT compilation during build works, it produces .eln files then!)
