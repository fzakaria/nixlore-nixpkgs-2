From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 20:49:16 +0000
Message-ID: <126991.rc652140230@nixpkgs.nixlore.dev>
In-Reply-To: <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
References: <126991@nixpkgs.nixlore.dev> <126991.patch.4177b2d3e9a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991#discussion_r652140230
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -92,57 +102,58 @@ stdenv.mkDerivation rec {
> [...]
> +    moveToOutput 'bin/reset'     "$out"
> +    moveToOutput 'bin/tabs'      "$out"
> +    moveToOutput 'bin/tic'       "$out"
> +    moveToOutput 'bin/tput'      "$out"
> +    moveToOutput 'bin/tset'      "$out"
> +    moveToOutput 'bin/captoinfo' "$out"
> +    moveToOutput 'bin/infotocap' "$out"
> +    moveToOutput 'bin/infocmp'   "$out"

I'm getting lots of errors here that all look like:

```
Moving /nix/store/nrw7dh0d9pggn1ngf6l1v5rciagqjpr7-ncurses-6.2-dev/bin/clear to /nix/store/x8d5mqkmnsw5n27fpw5f0jba3dxixdln-ncurses-6.2/bin/clear
rmdir: failed to remove '/nix/store/nrw7dh0d9pggn1ngf6l1v5rciagqjpr7-ncurses-6.2-dev/bin': Directory not empty` errors
```

Is there a way to resolve this?
