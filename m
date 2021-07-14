From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cask: Fix shebang of cask executable
Date: Wed, 14 Jul 2021 15:02:59 +0000
Message-ID: <123134.rc669700770@nixpkgs.nixlore.dev>
In-Reply-To: <123134.rc637572557@nixpkgs.nixlore.dev>
References: <123134@nixpkgs.nixlore.dev> <123134.rc637572557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123134#discussion_r669700770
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

@SuperSandro2000 Thanks for the hint. Adding bash to the build inputs totally solved the problem.  Instead of calling patchShebangs manually I added pre and post phase hooks to buildPhase and installPhase. This seems to be the preferred way of doing this kind of stuff in `nixpkgs`.
