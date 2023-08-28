From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 19:18:11 +0000
Message-ID: <252012.rc1307810541@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.fc04385d8c5f@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.fc04385d8c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1307810541
X-GitHub-Login: apfelkuchen6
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

this doesn't work for `biber-ms`.
