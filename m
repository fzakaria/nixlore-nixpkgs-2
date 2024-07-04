From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 15:13:53 +0000
Message-ID: <209941.rc1665838667@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1665409873@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1665409873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1665838667
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
> @@ -80,15 +81,19 @@ mkDerivation {
> [...]
>      wrapGAppsHook3
> +    glaxnimate
>    ];
>    # Both MLT and FFMpeg paths must be set or Kdenlive will complain that it
>    # doesn't find them. See:
>    # https://github.com/NixOS/nixpkgs/issues/83885
> -  patches = [ ./dependency-paths.patch ];
> +  patches = [ ./dependency-paths.patch ./dependency-paths-glaxnimate.patch ];

Technically, it was mostly to save me 2h of debugging & testing & compiling while I was quite busy for other stuff. I tried before to merge the two patches manually, but it turned out that for a reason I can't explain my patch was not applied (but I did not realized it directly), making me lose quite some time, first to realize that my patch was not applied, and then to find a way to combine these patches appropriately + burn some CPU power to compile both versions and redo a session of tests etc… And I thought that this small additional patch was not such a bad thing compared with the time it would save me ^^
