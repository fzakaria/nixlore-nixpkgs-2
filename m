From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Sat, 16 Apr 2022 04:40:49 +0000
Message-ID: <168076.rc851585036@nixpkgs.nixlore.dev>
In-Reply-To: <168076.rc850021430@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev> <168076.rc850021430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#discussion_r851585036
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25441,10 +25441,11 @@ with pkgs;
>  
>    em = callPackage ../applications/editors/em { };
>  
> -  emacs = emacs27;
> -  emacs-nox = emacs27-nox;
> +  emacs = emacs28;
> +  emacsNativeComp = emacs28NativeComp;

Gah.. I changed my mind about this.
I think we should set it to `emacsNativeComp` instead as it's the upstream name.

Iirc the reason why it's called `emacsGcc` in the overlay is because the derivation predates the whole `nativeComp` naming.
I will instead be changing the overlay and aliasing `emacsGcc` there to point to a `emacsNativeComp` attribute.

I've changed it back and force-pushed. Sorry for the noise.
