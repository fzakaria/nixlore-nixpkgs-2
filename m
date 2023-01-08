From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfft: add darwin support
Date: Sun, 08 Jan 2023 02:18:22 +0000
Message-ID: <209516.rc1064071625@nixpkgs.nixlore.dev>
In-Reply-To: <209516.patch.5dbe6b64ec11@nixpkgs.nixlore.dev>
References: <209516@nixpkgs.nixlore.dev> <209516.patch.5dbe6b64ec11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209516#discussion_r1064071625
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clfft/default.nix b/pkgs/development/libraries/clfft/default.nix
> @@ -1,21 +1,33 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-yp7u6qhpPYQpBw3d+VLg0GgMyZONVII8BsBCEoRZm4w=";
>    };
>  
>    sourceRoot = "source/src";
>  
> +  postPatch = ''
> +    sed -i '/-m64/d;/-m32/d' CMakeLists.txt

My only worry is this is too broad and could cause quiet weirdness in future versions of `CMakeLists.txt`
