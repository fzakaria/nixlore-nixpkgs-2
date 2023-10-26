From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 26 Oct 2023 20:50:51 +0000
Message-ID: <216245.c1781877005@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1781877005
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did some digging and found out that these modules are under `pygobject3` and `elevate` respectively. And this seems to at least make it not error about those missing modules but since I have run `howdy-gtk` as sudo, it doesn't pick up those packages. So `pygobject3` and `elevate` need to be added into the `nativeBuildInputs` for howdy.

These are already in the `py` definition [here](https://github.com/NixOS/nixpkgs/pull/216245/commits/2b0592eb73cd09491e4ef9fe879e2296e6d89dc7#diff-bcaa219057708d320a5e12e76453b8725be5fe6585932141ce27cfb55de4c68cR43-R50), which we use in the wrapper. Adding them to `nativeBuildInputs` or even replacing the `env python3` in the `.howdy-gtk-wrapped` file with `"${py}/bin/python3"` doesn't fix anything sadly.

> And if that doesn't fix it, then I suggestion just putting that on the back burner and adding the core components of the package into upstream so at least the package can be used for the mean time. This could possibly require some help from the package's developer themselves 🤔

What core components?
