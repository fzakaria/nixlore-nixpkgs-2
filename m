From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: fix build on darwin
Date: Fri, 09 Dec 2022 19:26:35 +0000
Message-ID: <205243.rc1044772567@nixpkgs.nixlore.dev>
In-Reply-To: <205243.rc1044240459@nixpkgs.nixlore.dev>
References: <205243@nixpkgs.nixlore.dev> <205243.rc1044240459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205243#discussion_r1044772567
X-GitHub-Login: risicle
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

Could you leave a (brief) comment indicating this? Otherwise someone is liable to remove it without realizing its importance.
