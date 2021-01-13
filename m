From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Wed, 13 Jan 2021 07:19:25 +0000
Message-ID: <109178.rc556307608@nixpkgs.nixlore.dev>
In-Reply-To: <109178.rc556120023@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev> <109178.rc556120023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#discussion_r556307608
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
> @@ -17,5 +17,6 @@ buildGoModule rec {
>      homepage = "https://github.com/bouk/babelfish";
>      license = licenses.mit;
>      maintainers = with maintainers; [ bouk kevingriffin ];
> +    platforms = platforms.unix;

I totally misread the `buildGoModule`'s `platforms` as being just `lib.platforms.all`, not `go.meta.platforms or lib.platforms.all` (which is basically just `platforms.linux ++ platforms.darwin`). I'd still prefer explicit platforms being set in Nixpkgs, but this is a discussion / RFC / what have you for another day. Feel free to close (or merge).
