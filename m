From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Tue, 29 Aug 2023 13:19:01 +0000
Message-ID: <252012.rc1308807513@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308807513
X-GitHub-Login: apfelkuchen6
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

This should also be removed. This hack was only neccessary because we manually called the configure scripts of the individual components. The top level configure script does the right thing automatically
