From: "tesq0" <tesq0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add a .desktop item
Date: Thu, 05 Aug 2021 12:44:14 +0000
Message-ID: <132745.rc683416899@nixpkgs.nixlore.dev>
In-Reply-To: <132745.rc683335703@nixpkgs.nixlore.dev>
References: <132745@nixpkgs.nixlore.dev> <132745.rc683335703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132745#discussion_r683416899
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -2,8 +2,14 @@
>  
>  let
>    version = "2.3.2";
> -in appimageTools.wrapType2 rec {
> +  src = fetchurl {
> +    # mirror of https://public-cdn.cloud.unity3d.com/hub/prod/UnityHub.AppImage
> +    url = "https://archive.org/download/unity-hub-${version}/UnityHub.AppImage";

That's a good point. I made a separate issue (#132781) for it as it's not related to the PR (src.url was not changed here, just moved up to a let expr)
