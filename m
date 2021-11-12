From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: conditionalize redundant Darwin patch
Date: Fri, 12 Nov 2021 16:55:46 +0000
Message-ID: <137858.rc748442519@nixpkgs.nixlore.dev>
In-Reply-To: <137858.patch.64764cc9d257@nixpkgs.nixlore.dev>
References: <137858@nixpkgs.nixlore.dev> <137858.patch.64764cc9d257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137858#discussion_r748442519
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -195,7 +195,8 @@ in with passthru; stdenv.mkDerivation {
>    prePatch = optionalString stdenv.isDarwin ''
>      substituteInPlace configure --replace '`/usr/bin/arch`' '"i386"'
>      substituteInPlace configure --replace '-Wl,-stack_size,1000000' ' '
> -  '' + optionalString (stdenv.isDarwin && x11Support) ''
> +  '' + optionalString (pythonOlder "3.9" && stdenv.isDarwin && x11Support) ''
> +    # Broken on >= 3.9; replaced with ./3.9/darwin-tcl-tk.patch

I think you could avoid rebuilding everything by moving this comment out of the string.

EDIT: or not. `>= 3.9` in comment misled me.
