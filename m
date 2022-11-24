From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxplay: 1.57 -> 1.58, fix build on darwin
Date: Thu, 24 Nov 2022 12:30:31 +0000
Message-ID: <200514.rc1031458331@nixpkgs.nixlore.dev>
In-Reply-To: <200514.patch.20cf3ae2d9a6@nixpkgs.nixlore.dev>
References: <200514@nixpkgs.nixlore.dev> <200514.patch.20cf3ae2d9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200514#discussion_r1031458331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uxplay/default.nix b/pkgs/servers/uxplay/default.nix
> @@ -1,27 +1,32 @@
> [...]
>      repo = "UxPlay";
>      rev = "v${version}";
> -    sha256 = "sha256-KdKpZi5OiC5GNON4rKy5vs1dt+CCWic7SKwZYN6jY9E=";
> +    sha256 = "sha256-KkYIj5W6yMQi8En24Bo77GMK/AOS2qJhadQJYSd7gXs=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace lib/CMakeLists.txt --replace ".a" ".dylib"

This looks a bit brittle to me. Why not use ``stdenv.hostPlatform.extensions.sharedLibrary``
