From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] moltenvk: refactor, update, and fix breakage
Date: Thu, 21 Jul 2022 04:53:31 +0000
Message-ID: <180988.rc926250361@nixpkgs.nixlore.dev>
In-Reply-To: <180988.rc917983382@nixpkgs.nixlore.dev>
References: <180988@nixpkgs.nixlore.dev> <180988.rc917983382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180988#discussion_r926250361
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
> @@ -96,100 +83,107 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      -lSPIRV-Tools-opt \
> +      -lspirv-cross-msl \
> +      -lspirv-cross-core \
> +      -lspirv-cross-glsl"
> +
>      pushd MoltenVKShaderConverter
> -      /usr/bin/xcodebuild build \
> +      xcodebuild build \

indenting between `pushd` and `popd` is a widely-accepted convention; it visually reinforces that those operations are going on elsewhere than the top level's working directory
