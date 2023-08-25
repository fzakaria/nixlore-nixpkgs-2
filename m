From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: make packages and schemes work as build inputs
Date: Fri, 25 Aug 2023 22:57:12 +0000
Message-ID: <251434.rc1306202975@nixpkgs.nixlore.dev>
In-Reply-To: <251434.rc1306146384@nixpkgs.nixlore.dev>
References: <251434@nixpkgs.nixlore.dev> <251434.rc1306146384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251434#discussion_r1306202975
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

> Actually, I think that all of this can be removed as TEXMFAUXDIRS is already included in TEXMF

It turns out that my `TEXMFAUXTREES` addition is not doing anything for `luaotfload`, it's just being ignored! There is no other equivalent variable where to fit the extra folder as far as I know. I'll have to consult the resolver code to be sure.
