From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.live-bootstrap: add helper for fetching useful files
Date: Sat, 27 May 2023 17:44:05 +0000
Message-ID: <234468.rc1208077357@nixpkgs.nixlore.dev>
In-Reply-To: <234468.patch.e2bb0bdd54a7@nixpkgs.nixlore.dev>
References: <234468@nixpkgs.nixlore.dev> <234468.patch.e2bb0bdd54a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234468#discussion_r1208077357
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/fetch-sources.py b/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/fetch-sources.py
> @@ -0,0 +1,166 @@
> [...]
> +  if regen:
> +    log("updating all hashes")
> +  else:
> +    log("updating only missing hashes")
> +  # start concurrently fetching sources
> +  new_sources = fetch_sources(regen, output_dict)
> +  # squash together the old sources with the updates
> +  merged_sources = update_sources(output_dict, new_sources)

probably don't need to bother merging/updating when `regen = True`...
