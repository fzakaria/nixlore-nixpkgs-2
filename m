From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix build on darwin
Date: Tue, 11 Jan 2022 03:24:38 +0000
Message-ID: <154302.rc781731411@nixpkgs.nixlore.dev>
In-Reply-To: <154302.rc781676040@nixpkgs.nixlore.dev>
References: <154302@nixpkgs.nixlore.dev> <154302.rc781676040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154302#discussion_r781731411
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -55,9 +55,11 @@ stdenv.mkDerivation {
>    checkFlags = map (T: "TESTNUM=${T}") (lib.stringToCharacters "ABCDEVW");
>  
>    # XXX: think/discuss about this, also with respect to nixos vs nix-on-X
> -  postInstall = ''
> +  postInstall = lib.optionalString stdenv.isDarwin ''
> +    make install.bin install.modules install.fns

Yes - I was so busy trying to fix the build I didn't even think about it. See #154403.
