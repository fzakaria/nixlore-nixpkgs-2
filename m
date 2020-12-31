From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:40:17 +0000
Message-ID: <108022.rc550419370@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550419370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blobby/default.nix b/pkgs/games/blobby/default.nix
> @@ -1,17 +1,16 @@
> [...]
>      sha256 = "1qpmbdlyhfbrdsq4vkb6cb3b8mh27fpizb71q4a21ala56g08yms";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [SDL2 SDL2_image libGLU libGL cmake physfs boost zip zlib
> -    unzip];
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [SDL2 SDL2_image libGLU libGL physfs boost zip zlib unzip];

```suggestion
  buildInputs = [ SDL2 SDL2_image libGLU libGL physfs boost zip zlib unzip ];
```

I think zip and unzip could be nativeBuildInputs.
