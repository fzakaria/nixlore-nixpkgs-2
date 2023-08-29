From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Tue, 29 Aug 2023 14:11:47 +0000
Message-ID: <252012.rc1308886946@nixpkgs.nixlore.dev>
In-Reply-To: <252012.rc1308807513@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.rc1308807513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308886946
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -241,92 +245,73 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
> [...]
> -        fi
> -  ''
> -  +
> -  ''
> -        mkdir -p "$path" && cd "$path"
> -        "../../../$path/configure" $configureFlags $extraConfig
> +    ++ lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
> +      " --cache-file=/dev/null";

Moved to `common.configureFlags`, hoping for the best
