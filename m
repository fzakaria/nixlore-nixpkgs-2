From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix build on darwin
Date: Mon, 10 Jan 2022 17:48:59 +0000
Message-ID: <154302.rc781414935@nixpkgs.nixlore.dev>
In-Reply-To: <154302.patch.845f228ff809@nixpkgs.nixlore.dev>
References: <154302@nixpkgs.nixlore.dev> <154302.patch.845f228ff809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154302#discussion_r781414935
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -55,7 +55,9 @@ stdenv.mkDerivation {
>    checkFlags = map (T: "TESTNUM=${T}") (lib.stringToCharacters "ABCDEVW");
>  
>    # XXX: think/discuss about this, also with respect to nixos vs nix-on-X
> -  postInstall = ''
> +  postInstall = lib.optional stdenv.isDarwin ''
> +    make install.bin install.modules install.fns
> +    '' ++ lib.optional stdenv.isLinux ''

This is removing too much stuff, I think?

You just want to apply the switch to the `make ...` line, not the entire `postInstall`
