From: "Doridian" <Doridian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make vendorSha256 or vendorHash optional in buildGoModule
Date: Thu, 02 Oct 2025 21:40:56 +0000
Message-ID: <186910.c3363274205@nixpkgs.nixlore.dev>
In-Reply-To: <186910@nixpkgs.nixlore.dev>
References: <186910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186910#issuecomment-3363274205
X-GitHub-Login: Doridian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, after some hyperfocus fueled investigation into this issue:

The way other programming languages are dealt with is by effectively reproducing the language's dependency fetcher in nix via `fetchurl` or related helpers.

These helpers have one way to pass into a fixed-output derivation: A cryptographic hash check, which seems to be possible at effectively any stage of the process (say, before or after extracting an archive).

The way Go's dependencies are listed in `go.sum` is by [dirhash](https://pkg.go.dev/golang.org/x/mod/sumdb/dirhash), their own invention it seems.

I have checked and it is not consistent with Nix's "nar" or "recursive" hashing method.

Therefor, to my knowledge, to support `go.sum` files, the following would be necessary:
- Implementing go's [dirhash](https://pkg.go.dev/golang.org/x/mod/sumdb/dirhash) in nix itself as a possible `outputHashMode`
- Add a fetch helper that fetches the go dependencies and passes them into a fixed-output derivation via this hash method. The easiest way to fetch the dependencies might be Go's first-party module proxy server (proxy.golang.org) via the [simple HTTP protocol](https://go.dev/ref/mod#goproxy-protocol), which can essentially just be string concatted together from `go.sum`


The reason this is an issue seems to be how other languages usually hash the archives/artifacts that they host (like the .tar.gz archives), rather than the contents, so replicating the hashing of those dependency systems in Nix is possible via existing Nix facilities.
