From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Fri, 14 Jul 2023 08:39:41 +0000
Message-ID: <229265.rc1263467051@nixpkgs.nixlore.dev>
In-Reply-To: <229265.rc1263096353@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev> <229265.rc1263096353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1263467051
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

Chromium compiles a *ton* of stuff for both the `hostPlatform` and the `buildPlatform` (which, confusingly, it calls "`host`"... argh).  For example, in order to dump out a "quick-start image" for the javascript VM it builds an entire `buildPlatform` version of it!

I could slog through every last dependency and figure out exactly which ones are/aren't needed on the host, but then that list would need to be maintained separately.  It's definitely more than half of them.
