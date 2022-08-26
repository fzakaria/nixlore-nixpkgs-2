From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 26 Aug 2022 09:37:18 +0000
Message-ID: <188002.rc955861019@nixpkgs.nixlore.dev>
In-Reply-To: <188002.r1086693578@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.r1086693578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r955861019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22836,7 +22836,7 @@ with pkgs;
>      withPerl = false;
>      # We don't use `with` statement here on purpose!
>      # See https://github.com/NixOS/nixpkgs/pull/10474#discussion_r42369334
> -    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];
> +    modules = [ nginxModules.brotli nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];

Those changes where really dangerous for moreheaders because if you still had it in ``services.nginx.additionalModules`` then the module would be compiled twice in without any errors and only at runtime when handling they would crash. We must handle this better from now on.

My suggestions:
- assert if ``services.nginx.additionalModules`` combined with ``modules`` contains duplicates package and maybe pname wise and hard fail if so
- we must update the description of ``services.nginx.additionalModules`` because it still contain brotli.
and maybe we should only add it to ``services.nginx.additionalModules`` when brotli is enabled. Building nginx is really quick and fast.
