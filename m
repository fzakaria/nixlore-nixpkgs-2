From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Sat, 26 Aug 2023 11:49:16 +0000
Message-ID: <251434.rc1306423994@nixpkgs.nixlore.dev>
In-Reply-To: <251434.rc1306146384@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.rc1306146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306423994
X-GitHub-Login: xworld21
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

...so if I move `$TEXMFAUXTREES` in *front* of `$TEXMFHOME`, everything works out exactly as it should without `OSFONTDIR` (checked with multiple fonts and verified that `TEXMFHOME` is still picked up correctly). As soon as the other test PR is merged, I'll add a test. I won't try to figure out why the position is relevant.
