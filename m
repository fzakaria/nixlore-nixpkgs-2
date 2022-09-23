From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.1.2 -> unstable-2022-09-21
Date: Fri, 23 Sep 2022 01:13:47 +0000
Message-ID: <192163.rc978197657@nixpkgs.nixlore.dev>
In-Reply-To: <192163.rc977792552@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev> <192163.rc977792552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163#discussion_r978197657
X-GitHub-Login: tengkuizdihar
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

> So instead of using v0.2.0, should I just use https://github.com/lapce/lapce/commit/c5a924ef34250e9117e2b57c19c1f29f6b9b3ea7 and then patch it with https://github.com/lapce/lapce/commit/36c0eb50616263ea96d3535dc0be2432f1888b88.patch? Just checked, this patch is already in https://github.com/lapce/lapce/commit/c5a924ef34250e9117e2b57c19c1f29f6b9b3ea7.

@0x715C can I also ask what do you think of this? Am I understanding what @SuperSandro2000 right?
