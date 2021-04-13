From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: init at 1.3.1
Date: Tue, 13 Apr 2021 11:31:47 +0000
Message-ID: <119293.rc612362829@nixpkgs.nixlore.dev>
In-Reply-To: <119293.patch.c9997666d5de@nixpkgs.nixlore.dev>
References: <119293@nixpkgs.nixlore.dev> <119293.patch.c9997666d5de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119293#discussion_r612362829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  preBuild = ''
> +    # copy the webclient-files to the expected "dist" directory
> +    mkdir -p dist
> +    cp -a ${jmpDist}/* dist
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $out/Applications

```suggestion
    mkdir -p $out/bin $out/Applications
```
