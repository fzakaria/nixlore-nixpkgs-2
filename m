From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.173.4 -> 3.173.20, stop using nixpkgs electron
Date: Tue, 03 Oct 2023 15:00:57 +0000
Message-ID: <247061.rc1344265366@nixpkgs.nixlore.dev>
In-Reply-To: <247061.rc1344108522@nixpkgs.nixlore.dev>
References: <247061@nixpkgs.nixlore.dev> <247061.rc1344108522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247061#discussion_r1344265366
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
> @@ -1,45 +1,38 @@
> [...]
> -  dontConfigure = true;
> -
> -  dontBuild = true;
> +  src = fetchurl (srcjson.appimage.${stdenv.hostPlatform.system} or throwSystem);
>  
> -  nativeBuildInputs = [ makeWrapper dpkg desktop-file-utils ];
> +  appimageContents = appimageTools.extract {
> +    inherit name src;

Thanks for the pointer! That should be
```suggestion
    inherit pname version src;
```
right?
