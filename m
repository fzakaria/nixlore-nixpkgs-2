From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update socket2 in (some) packages for Rust 1.64 compatibility
Date: Fri, 07 Oct 2022 09:24:31 +0000
Message-ID: <194845.rc989883928@nixpkgs.nixlore.dev>
In-Reply-To: <194845.patch.06eccdaa8b8d@nixpkgs.nixlore.dev>
References: <194845@nixpkgs.nixlore.dev> <194845.patch.06eccdaa8b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194845#discussion_r989883928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/martin/default.nix b/pkgs/servers/geospatial/martin/default.nix
> @@ -8,12 +8,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    sha256 = "1i9zhmjkgid4s90n52wqmrl3lwswcaxd6d47ssycgjl1nv0jla4k";
> +    hash = "sha256-kygqwbaByse81oc007piXHM6aK6Yi2JB0qTFN2WFP8U=";
>    };
>  
> -  cargoSha256 = "1jgl8s6h4pqhn189swrhn896kw1rkmqpf7dq52ry2rdci80g02nq";
> +  cargoPatches = [
> +    # Remove after a new release, tracked by https://github.com/maplibre/martin/issues/410.
> +    ./update-socket2-for-rust-1.64.patch

We can't fetch this?
