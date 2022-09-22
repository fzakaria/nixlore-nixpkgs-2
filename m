From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.1.2 -> unstable-2022-09-21
Date: Thu, 22 Sep 2022 15:21:49 +0000
Message-ID: <192163.rc977792552@nixpkgs.nixlore.dev>
In-Reply-To: <192163.patch.f224b8a25133@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev> <192163.patch.f224b8a25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163#discussion_r977792552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -17,28 +17,33 @@
> [...]
>      pkg-config
>      perl
>      copyDesktopItems
> +    wrapGAppsHook # FIX: No GSettings schemas are installed on the system
> +    gobject-introspection
>    ];
>  
> +  cargoPatches = [ ./treesitterfix.patch ];

This is from https://github.com/lapce/lapce/compare/v0.2.0...MinusGix:36c0eb50616263ea96d3535dc0be2432f1888b88 right?

Then first for the size we should fetchpatch it and alternative just fetch the right source straight away and then apply the one patch we need.

eg fetch https://github.com/lapce/lapce/commit/c5a924ef34250e9117e2b57c19c1f29f6b9b3ea7 and https://github.com/lapce/lapce/commit/36c0eb50616263ea96d3535dc0be2432f1888b88.patch
