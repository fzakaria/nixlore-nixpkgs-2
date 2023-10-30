From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Mon, 30 Oct 2023 10:01:08 +0000
Message-ID: <229265.rc1375952830@nixpkgs.nixlore.dev>
In-Reply-To: <229265.rc1375338759@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev> <229265.rc1375338759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1375952830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -268,9 +321,27 @@ let
> [...]
>        disable_fieldtrial_testing_config = true;
> +
> +      # note: chromium calls buildPlatform "host" and calls hostPlatform "target"
> +      host_cpu      = chromiumRosettaStone.cpu stdenv.buildPlatform;
> +      host_os       = chromiumRosettaStone.os  stdenv.buildPlatform;
> +      target_cpu    = chromiumRosettaStone.cpu stdenv.hostPlatform;
> +      v8_target_cpu = chromiumRosettaStone.cpu stdenv.hostPlatform;
> +      target_os     = chromiumRosettaStone.os  stdenv.hostPlatform;

Possible improvement:

- https://github.com/NixOS/nixpkgs/pull/264326
