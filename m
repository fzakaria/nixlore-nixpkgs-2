From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 04 Nov 2022 19:42:11 +0000
Message-ID: <192285.rc1014412323@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1012354141@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1012354141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1014412323
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,267 @@
> [...]
> +
> +      # Cache objects in slices of 1 MiB
> +      slice 1m;
> +      proxy_cache_key $host$uri$is_args$args$slice_range;
> +      proxy_set_header Range $slice_range;
> +
> +      # Decouple client and upstream requests
> +      proxy_buffering on;

I made a suggestion here: https://github.com/NixOS/nixpkgs/pull/192285/files#r1014412099
