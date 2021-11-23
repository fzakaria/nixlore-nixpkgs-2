From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpunit: remove builder.sh
Date: Tue, 23 Nov 2021 16:29:31 +0000
Message-ID: <147110.rc755308895@nixpkgs.nixlore.dev>
In-Reply-To: <147110.patch.71a9cbd32c8a@nixpkgs.nixlore.dev>
References: <147110@nixpkgs.nixlore.dev> <147110.patch.71a9cbd32c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147110#discussion_r755308895
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/httpunit/default.nix b/pkgs/development/libraries/java/httpunit/default.nix
> @@ -1,15 +1,23 @@
> [...]
> +    url = "mirror://sourceforge/httpunit/httpunit-${version}.zip";
>      sha256 = "09gnayqgizd8cjqayvdpkxrc69ipyxawc96aznfrgdhdiwv8l5zf";
>    };
>  
> -  inherit unzip;
> +  nativeBuildInputs = [ unzip ];
> +
> +  installPhase = ''

By this point, unzip should be already executed in the `unpackPhase`. I suggest to either use the unpacked copy or to change this to
```suggestion
  buildCommand = ''
```
(you don't need hooks with it)
