From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: add gawk to build inputs
Date: Tue, 25 Oct 2022 15:52:25 +0000
Message-ID: <197736.c1290781001@nixpkgs.nixlore.dev>
In-Reply-To: <197736@nixpkgs.nixlore.dev>
References: <197736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197736#issuecomment-1290781001
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does the program shell out to gawk? `buildInputs` usually means libraries to be linked against, for runtime wrapping, you will need to use something like `makeWrapper` + `wrapProgram`

It shells out to awk scripts, see here for one of the scripts as an example: https://git.sr.ht/~rjarry/aerc/tree/master/item/filters/colorize#L1

I don't think `wrapProgram` / `makeWrapper` is appropriate because it creates an unneeded (and inefficient) wrapper.

The only thing needed is to patch the shebangs line, which https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh does automatically in the `fixup` phase, as long as `awk` is in `$PATH`.
