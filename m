From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cask: Fix shebang of cask executable
Date: Sat, 10 Jul 2021 13:44:21 +0000
Message-ID: <123134.rc667341055@nixpkgs.nixlore.dev>
In-Reply-To: <123134.rc637572557@nixpkgs.nixlore.dev>
References: <123134@nixpkgs.nixlore.dev> <123134.rc637572557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123134#discussion_r667341055
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cask/default.nix b/pkgs/development/tools/cask/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ''
>      emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
> +    patchShebangs bin/cask

The suggested solution does not produce the expected result. As soon as I add the `--host` argument to the patchShebangs command the resulting executable is not correctly patched anymore.
