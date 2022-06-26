From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: make dugite use the `git` in nixpkgs
Date: Sun, 26 Jun 2022 04:50:35 +0000
Message-ID: <177704.rc906755169@nixpkgs.nixlore.dev>
In-Reply-To: <177704.patch.231b04201c2b@nixpkgs.nixlore.dev>
References: <177704@nixpkgs.nixlore.dev> <177704.patch.231b04201c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177704#discussion_r906755169
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -29,6 +28,12 @@ stdenv.mkDerivation rec {
>      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
>      cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
>  
> +    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
> +    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod +w $out/share/${pname}/resources/app/node_modules/dugite
> +    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod -w $out/share/${pname}/resources/app/node_modules/dugite

I think it's not necessary to change the permissions:
```suggestion
    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
```
besides that, LGTM.
