From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 20:58:11 +0000
Message-ID: <251434.rc1306146384@nixpkgs.nixlore.dev>
In-Reply-To: <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.patch.0d615e5bcd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306146384
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/package-setup-hook.sh b/pkgs/tools/typesetting/tex/texlive/package-setup-hook.sh
> @@ -0,0 +1,12 @@
> +{
> +  local texFolder
> +  local texFolders
> +  texFolders=(@texFolders@)
> +  for texFolder in "${texFolders[@]}" ; do
> +    addToSearchPath TEXMFAUXTREES "$texFolder"
> +    if [[ -d "$texFolder/fonts" ]] ; then
> +      addToSearchPath OSFONTDIR "$texFolder/fonts"

OSFONTDIR is interpolated in OPENTYPEFONTS in texmf.cnf as
```
% OpenType outline fonts.
OPENTYPEFONTS = $TEXMFDOTDIR;$TEXMF/fonts/{opentype,truetype}//;$OSFONTDIR//
```
Thus if if OSFONTDIR contains multiple directories, they must be separated by `//:` as otherwise recursion is only enabled for the last one.
