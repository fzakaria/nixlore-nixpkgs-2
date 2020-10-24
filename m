From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use official build settings
Date: Sat, 24 Oct 2020 10:17:17 +0000
Message-ID: <101467.rc511379675@nixpkgs.nixlore.dev>
In-Reply-To: <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
References: <101467@nixpkgs.nixlore.dev> <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101467#discussion_r511379675
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -195,48 +203,26 @@ let
> [...]
> 
>      gnFlags = mkGnFlags ({
> -      use_lld = false;
> -      use_gold = stdenv.buildPlatform.is64bit;  # ld.gold outs-of-memory on i686
> -      gold_path = "${stdenv.cc}/bin";
> +      custom_toolchain = "//build/toolchain/linux/unbundle:default";
> +      host_toolchain = "//build/toolchain/linux/unbundle:default";
> +      is_official_build = true;

YAY \o/ :tada:
