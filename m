From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] webkitgtk: fix build on darwin
Date: Sun, 14 Mar 2021 00:11:19 +0000
Message-ID: <116233.rc593818581@nixpkgs.nixlore.dev>
In-Reply-To: <116233.patch.374e34b062c3@nixpkgs.nixlore.dev>
References: <116233@nixpkgs.nixlore.dev> <116233.patch.374e34b062c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116233#discussion_r593818581
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -167,11 +196,16 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DUSE_APPLE_ICU=OFF"
> +    "-DENABLE_WEB_CRYPTO=OFF"
> +  ] ++ optional (stdenv.hostPlatform.isLinux && enableGLES) "-DENABLE_GLES2=ON";
>  
>    postPatch = ''
>      patchShebangs .
> -  '';
> +  '' + ''

Trailing whitespace.
