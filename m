From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 20:34:39 +0000
Message-ID: <252012.rc1307924669@nixpkgs.nixlore.dev>
In-Reply-To: <252012.rc1307810541@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.rc1307810541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1307924669
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -118,17 +118,20 @@ let
>        {
>          passthru = commonPassthru // { tlType = "bin"; };
>          inherit meta;
> -        # shebang interpreters
> -        buildInputs = (args.extraBuildInputs or [ ]) ++ [ bash perl ] ++ (lib.attrVals (args.scriptExts or [ ]) extToInput);
> +        # shebang interpreters and compiled binaries
> +        buildInputs = let outName = builtins.replaceStrings [ "-" ] [ "_" ] pname; in

so `outName` should only be used for `core.${outName}` and `core-big.${outName}`, of course, done
