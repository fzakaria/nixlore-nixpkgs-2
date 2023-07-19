From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipu6-camera-hal, icamerasrc: fix compilation
Date: Wed, 19 Jul 2023 16:41:33 +0000
Message-ID: <244378.rc1268336187@nixpkgs.nixlore.dev>
In-Reply-To: <244378.patch.6c5f0ae88669@nixpkgs.nixlore.dev>
References: <244378@nixpkgs.nixlore.dev> <244378.patch.6c5f0ae88669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244378#discussion_r1268336187
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ipu6-camera-hal/default.nix b/pkgs/development/libraries/ipu6-camera-hal/default.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation {
>    ];
>  
>    NIX_CFLAGS_COMPILE = [
> +    "-Wno-error"

I first tried to only disable the actual warnings that showed up. One of those was `unused-but-set-variable` which can be disabled. But the other warning was related to redefinition of `_FORTIFY_SOURCE` and I found no way to disable it short of disabling all warnings as errors.
