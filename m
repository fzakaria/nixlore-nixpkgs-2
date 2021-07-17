From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: generate fmtutil.cnf
Date: Sat, 17 Jul 2021 12:23:02 +0000
Message-ID: <130041.rc671690835@nixpkgs.nixlore.dev>
In-Reply-To: <130041.rc671686873@nixpkgs.nixlore.dev>
References: <130041@nixpkgs.nixlore.dev> <130041.rc671686873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130041#discussion_r671690835
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -212,7 +224,7 @@ in (buildEnv {
>  
>      perl `type -P mktexlsr.pl` ./share/texmf
>      ${bin.texlinks} "$out/bin" && wrapBin
> -    (perl `type -P fmtutil.pl` --sys --all || true) | grep '^fmtutil' # too verbose
> +    perl `type -P fmtutil.pl` --sys --all | grep '^fmtutil' # too verbose

Uhm, the intention is for the build to fail if `fmtutil` fails. At the moment, the build does fail if e.g. `fmtutil.cnf` contains formats for which the binaries are not available.
