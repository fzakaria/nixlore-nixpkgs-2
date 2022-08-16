From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goxel: 0.10.8 -> 0.11.0, use make install
Date: Tue, 16 Aug 2022 13:13:34 +0000
Message-ID: <186930.rc946761758@nixpkgs.nixlore.dev>
In-Reply-To: <186930.patch.ce69eab876cc@nixpkgs.nixlore.dev>
References: <186930@nixpkgs.nixlore.dev> <186930.patch.ce69eab876cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186930#discussion_r946761758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/goxel/default.nix b/pkgs/applications/graphics/goxel/default.nix
> @@ -3,28 +3,29 @@
> [...]
>    buildInputs = [ glfw3 gtk3 libpng12 ];
> -  NIX_LDFLAGS = "-lpthread";
>  
>    buildPhase = ''
> +    runHook preBuild
>      make release
> +    runHook postBuild
>    '';

```suggestion
  makeTarget = [ "release" ];
```
