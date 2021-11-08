From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Mon, 08 Nov 2021 09:28:25 +0000
Message-ID: <143525.rc744541014@nixpkgs.nixlore.dev>
In-Reply-To: <143525.patch.14c30c8521a8@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.patch.14c30c8521a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r744541014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/prefetch.sh b/pkgs/development/libraries/science/math/libtorch/prefetch.sh
> @@ -0,0 +1,37 @@
> [...]
> +
> +for url_and_key in "${url_and_key_list[@]}"; do
> +  key=$(echo "$url_and_key" | cut -d' ' -f1)
> +  url=$(echo "$url_and_key" | cut -d' ' -f2)
> +  name=$(echo "$url_and_key" | cut -d' ' -f3)
> +
> +  echo "prefetching ${url}..."
> +  hash=$(nix hash to-sri --type sha256 `nix-prefetch-url --unpack "$url" --name "$name"`)

```suggestion
  hash=$(nix hash to-sri --type sha256 $(nix-prefetch-url --unpack "$url" --name "$name"))
```

This requires nix-command to be enabled on the latest version where also sri hashes are shown.
