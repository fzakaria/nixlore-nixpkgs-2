From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Fri, 14 Jul 2023 06:00:05 +0000
Message-ID: <229265.rc1263328103@nixpkgs.nixlore.dev>
In-Reply-To: <229265.rc1263096353@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev> <229265.rc1263096353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1263328103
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

After investigating more closely I think the comment is incorrect.

I think `pkgsBuildBuild.libpng` is needed for something Chromium is doing at build time, not because of anything related to splicing.  I'm verifying this and will remove the comment (or the entire line) once I do.
