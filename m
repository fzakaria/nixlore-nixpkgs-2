From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.xterm: fix build
Date: Mon, 20 Mar 2023 13:07:26 +0000
Message-ID: <220731.rc1142086353@nixpkgs.nixlore.dev>
In-Reply-To: <220731.rc1141269623@nixpkgs.nixlore.dev>
References: <220731@nixpkgs.nixlore.dev> <220731.rc1141269623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220731#discussion_r1142086353
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/xterm/default.nix b/pkgs/applications/terminal-emulators/xterm/default.nix
> @@ -54,8 +54,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Work around broken "plink.sh".
> -  NIX_LDFLAGS = "-lXmu -lXt -lICE -lX11 -lfontconfig";
> +  env = {
> +    # Work around broken "plink.sh".
> +    NIX_LDFLAGS = "-lXmu -lXt -lICE -lX11 -lfontconfig";
> +  } // lib.optionalAttrs stdenv.hostPlatform.isMusl {
> +    NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";

Done
