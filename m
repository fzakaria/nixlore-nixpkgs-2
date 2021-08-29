From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless-ng: Fix /proc access for service
Date: Sun, 29 Aug 2021 20:29:22 +0000
Message-ID: <136092.rc698066663@nixpkgs.nixlore.dev>
In-Reply-To: <136092.patch.4451ceb8ea73@nixpkgs.nixlore.dev>
References: <136092@nixpkgs.nixlore.dev> <136092.patch.4451ceb8ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136092#discussion_r698066663
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -61,6 +60,8 @@ let
>      ProtectKernelModules = true;
>      ProtectKernelTunables = true;
>      ProtectProc = "invisible";
> +    # django-q reads /proc/stat for CPU and memory information
> +    ProcSubset = "all";

Not important, but moving the option breaks the alphabetical sorting. (I see that you moved it to the other /proc option. Just wanted to mention the intention behind the original order.)
