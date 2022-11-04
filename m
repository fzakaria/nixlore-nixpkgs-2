From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 04 Nov 2022 19:41:53 +0000
Message-ID: <192285.rc1014412099@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.2490ee906edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1014412099
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
> @@ -0,0 +1,267 @@
> [...]
> +      proxy_cache akkoma_media_cache;
> +
> +      # Cache objects in slices of 1 MiB
> +      slice 1m;
> +      proxy_cache_key $host$uri$is_args$args$slice_range;
> +      proxy_set_header Range $slice_range;
> +
> +      # Decouple client and upstream requests

```suggestion
      # Decouple client and upstream responses
```
