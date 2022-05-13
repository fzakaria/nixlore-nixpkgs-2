From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Fri, 13 May 2022 20:29:46 +0000
Message-ID: <171640.rc872781695@nixpkgs.nixlore.dev>
In-Reply-To: <171640.rc872687794@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.rc872687794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r872781695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -115,6 +116,7 @@ in stdenv.mkDerivation rec {
>      libwebp
>      libheif
>      python
> +    python2Packages.pygtk

I guess we might want to fix it in `buildEnv` so that we do not need to manually replicate `multiple-outputs.sh` hook in `postBuild`. See https://github.com/NixOS/nixpkgs/pull/123535.
