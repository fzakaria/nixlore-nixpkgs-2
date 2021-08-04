From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: 21.01.14.108 -> 21.06.14.110
Date: Wed, 04 Aug 2021 20:46:35 +0000
Message-ID: <132679.rc682947537@nixpkgs.nixlore.dev>
In-Reply-To: <132679.patch.1ea80bbf32eb@nixpkgs.nixlore.dev>
References: <132679@nixpkgs.nixlore.dev> <132679.patch.1ea80bbf32eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132679#discussion_r682947537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/roswell/default.nix b/pkgs/development/tools/roswell/default.nix
> @@ -19,7 +26,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      wrapProgram $out/bin/ros \
> -      --add-flags 'lisp=sbcl-bin/system sbcl-bin.version=system' \
> +      --set image `basename $out` --add-flags 'lisp=sbcl-bin/system sbcl-bin.version=system -L sbcl-bin' \

```suggestion
      --set image `basename $out` \
      --add-flags 'lisp=sbcl-bin/system sbcl-bin.version=system -L sbcl-bin' \
```
