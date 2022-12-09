From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: fix build on darwin
Date: Fri, 09 Dec 2022 19:40:14 +0000
Message-ID: <205243.rc1044788927@nixpkgs.nixlore.dev>
In-Reply-To: <205243.rc1044240459@nixpkgs.nixlore.dev>
References: <205243@nixpkgs.nixlore.dev> <205243.rc1044240459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205243#discussion_r1044788927
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fluidsynth/default.nix b/pkgs/applications/audio/fluidsynth/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-7SuM7a8IIecAJ83QvJfUba/wArAEXywqL2HwVbeG8H4=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "CMAKE_INSTALL_NAME_DIR" "_"

I updated the PR with a much better solution. Do I still need to add a comment on that?
