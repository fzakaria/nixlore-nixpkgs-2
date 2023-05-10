From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: update, switch to qt6, clean up, etc
Date: Wed, 10 May 2023 09:13:32 +0000
Message-ID: <228872.rc1189600900@nixpkgs.nixlore.dev>
In-Reply-To: <228872.rc1189598729@nixpkgs.nixlore.dev>
References: <228872@nixpkgs.nixlore.dev> <228872.rc1189598729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228872#discussion_r1189600900
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -57,71 +64,82 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DYUZU_ENABLE_LTO=ON"
>  
> +    # build with qt6
> +    "-DENABLE_QT6=ON"
>      "-DENABLE_QT_TRANSLATION=ON"
> +
> +    # use system libraries
> +    "-DYUZU_USE_EXTERNAL_SDL2=OFF"

No. "External" here means "from the `external` directory in the repo". I don't know why.
