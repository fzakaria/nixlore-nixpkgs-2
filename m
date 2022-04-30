From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Sat, 30 Apr 2022 16:33:24 +0000
Message-ID: <171019.rc862373745@nixpkgs.nixlore.dev>
In-Reply-To: <171019.patch.d3515dd4a78f@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.patch.d3515dd4a78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r862373745
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,21 +1,40 @@
> [...]
> -    ocaml findlib menhir
> -    ocaml_pcre parmap stdcompat
> -    python3 ncurses pkg-config
> +  patches = [
> +    # Fix data path lookup.
> +    # https://github.com/coccinelle/coccinelle/pull/270
> +    (fetchpatch {
> +      url = "https://github.com/coccinelle/coccinelle/commit/2fb5fd176c3a8b79b6b3648bdffe9c6761f3136c.patch";

We might want to use https://github.com/coccinelle/coccinelle/commit/540888ff426e0b1f7907b63ce26e712d1fc172cc instead.
