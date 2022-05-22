From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Add support for building the Zink driver
Date: Sun, 22 May 2022 17:29:10 +0000
Message-ID: <122147.rc878902066@nixpkgs.nixlore.dev>
In-Reply-To: <122147.patch.e5caa559c41a@nixpkgs.nixlore.dev>
References: <122147@nixpkgs.nixlore.dev> <122147.patch.e5caa559c41a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122147#discussion_r878902066
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -144,7 +145,8 @@ self = stdenv.mkDerivation {
>      ++ lib.optionals stdenv.isLinux [ libomxil-bellagio libva-minimal ]
>      ++ lib.optionals stdenv.isDarwin [ libunwind ]
>      ++ lib.optionals enableOpenCL [ libclc llvmPackages.clang llvmPackages.clang-unwrapped ]
> -    ++ lib.optional withValgrind valgrind-light;
> +    ++ lib.optional withValgrind valgrind-light
> +    ++ lib.optional (elem "zink" galliumDrivers) vulkan-loader;

I was confused by this, because according to Mesa's meson option definitions, `-Dgallium-drivers=auto` is supposed to build all drivers compatible with the architecture.  Having looked into it, `auto` never includes `zink`, so we don't have to worry about adding it in the `auto` case on the right platform.

I think there should be a comment explaining this so that future readers don't think they've spotted a bug like I did.
