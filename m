From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Thu, 13 Jul 2023 22:09:57 +0000
Message-ID: <229265.rc1263096353@nixpkgs.nixlore.dev>
In-Reply-To: <229265.patch.0a05fbb9a010@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev> <229265.patch.0a05fbb9a010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1263096353
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -129,16 +161,29 @@ let
> [...]
>  
> +    depsBuildBuild = [
> +      buildPlatformLlvmStdenv
> +      buildPlatformLlvmStdenv.cc
> +      pkgsBuildBuild.pkg-config
> +      libuuid
> +      libpng  # `.override` used below does not splice
> +    ] ++ buildInputs;

That's weird, Why is it necessary
