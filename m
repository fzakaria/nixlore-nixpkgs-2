From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cask: Fix shebang of cask executable
Date: Wed, 14 Jul 2021 01:00:53 +0000
Message-ID: <123134.rc669206341@nixpkgs.nixlore.dev>
In-Reply-To: <123134.rc637572557@nixpkgs.nixlore.dev>
References: <123134@nixpkgs.nixlore.dev> <123134.rc637572557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123134#discussion_r669206341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cask/default.nix b/pkgs/development/tools/cask/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ''
>      emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
> +    patchShebangs bin/cask

🤔 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh#L21

You may need to add the package to buildInput that are added to the shebang.
