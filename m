From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.1.3 -> 2.1.4
Date: Tue, 10 Jan 2023 21:23:23 +0000
Message-ID: <208957.rc1066360827@nixpkgs.nixlore.dev>
In-Reply-To: <208957.rc1061805325@nixpkgs.nixlore.dev>
References: <208957@nixpkgs.nixlore.dev> <208957.rc1061805325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208957#discussion_r1066360827
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchurl, makeWrapper, getconf,
> -  ocaml, unzip, ncurses, curl, bubblewrap
> +  ocaml, unzip, ncurses, curl, bubblewrap, Foundation

> I did a PR upstream that change Foundation to CoreFoundation so we will need to reference CoreServices in next version.

Then we can do this in the next version.

> Also doesn't the goal of nix is to provide explicit list ? Because CoreService was referenced explicitly in the build.

Making dependencies explicit is usually a good thing, but it is unneeded, as in this case, if CoreServices is a (mandatorily) propagated dependency of Foundation.
