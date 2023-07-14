From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Fri, 14 Jul 2023 08:43:35 +0000
Message-ID: <229265.rc1263470706@nixpkgs.nixlore.dev>
In-Reply-To: <229265.rc1263096353@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev> <229265.rc1263096353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1263470706
X-GitHub-Login: ghost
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

See ea7c3166548919ba63c204f47598e8522de1c2d3
