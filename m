From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Link native-lisp directory into Mac app
Date: Wed, 18 Nov 2020 21:00:49 +0000
Message-ID: <103933.rc526417361@nixpkgs.nixlore.dev>
In-Reply-To: <103933.patch.9fe162f5399e@nixpkgs.nixlore.dev>
References: <103933@nixpkgs.nixlore.dev> <103933.patch.9fe162f5399e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103933#discussion_r526417361
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -151,6 +151,8 @@ in stdenv.mkDerivation {
>    '' + lib.optionalString withNS ''
>      mkdir -p $out/Applications
>      mv nextstep/Emacs.app $out/Applications
> +  '' + lib.optionalString (nativeComp && withNS) ''
> +    ln -snf $out/lib/emacs/28.0.50/native-lisp $out/Applications/Emacs.app/Contents/native-lisp

```suggestion
    ln -snf $out/lib/emacs/*/native-lisp $out/Applications/Emacs.app/Contents/native-lisp
```
