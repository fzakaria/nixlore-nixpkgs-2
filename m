From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Fri, 31 Jul 2020 08:13:41 +0000
Message-ID: <93912.rc463469422@nixpkgs.nixlore.dev>
In-Reply-To: <93912.rc463319925@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev> <93912.rc463319925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#discussion_r463469422
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -100,6 +100,8 @@ in rec {
>          cp ${cctools_}/bin/$i $out/bin
>        done
>  
> +      cp -d ${darwin.libtapi}/lib/libtapi* $out/lib

`libtapi` is enabled everywhere, so the `ld` that's included in the bootstrap tools now depends on `libtapi`. The intent is to make sure that the bootstrap tools can be updated, but this change doesn't require a bootstrap tools update.

Removing this causes
```
$ nix-build pkgs/stdenv/darwin/make-bootstrap-tools.nix -A test
[...]
dyld: Library not loaded: @rpath/libtapi.dylib
  Referenced from: /nix/store/ym4nscqv1h7sxn6b6dby0i4106lcw9sr-unpack/bin/ld
  Reason: image not found
```

I do want to regenerate the bootstrap tools as part of my overall goals. Next step is a `.tbd` based libSystem which I have on a branch. It can link `hello` on Big Sur, but there's still a decent amount of work before I can open that as a PR.
