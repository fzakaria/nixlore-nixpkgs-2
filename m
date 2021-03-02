From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Tue, 02 Mar 2021 15:05:04 +0000
Message-ID: <112083.c788973819@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-788973819
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and implemented the subpath feature. You can now write a derivation that uses files from parent directories. For example, you may want to write a Nix expression in a project's `doc` directory to generate html.

 - `makelib/lib.make` with makefile rules
 - `README.md`; another file we want to use
 - `doc/Makefile` that has `include ../makelib/lib.make`

It's a bit of a contrived example, but situations like these happen all the time with various auxiliary files aren't directly in the subpath where you need them. With this PR, we don't have to touch the existing makefiles and we don't have to base our source on the parent directory and filter away almost everything. `doc/default.nix` can look like:

```nix
{ stdenv, pandoc, lib }:
stdenv.mkDerivation {
  name = "README.html";
  nativeBuildInputs = [ pandoc ];
  src = with lib.sources; extend (cleanSource ./.) [(cleanSource ../makelib) ../README.md];
}
```
