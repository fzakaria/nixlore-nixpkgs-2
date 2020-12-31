From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:55:23 +0000
Message-ID: <108022.rc550421906@nixpkgs.nixlore.dev>
In-Reply-To: <108022.rc550419370@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.rc550419370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550421906
X-GitHub-Login: siraben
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

Just tested, looks like only `zip` is used, and I moved it into native.
