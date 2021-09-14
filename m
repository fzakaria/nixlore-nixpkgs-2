From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torchvision-bin: 0.9.1 -> 0.10.0
Date: Tue, 14 Sep 2021 04:29:05 +0000
Message-ID: <135874.rc707899896@nixpkgs.nixlore.dev>
In-Reply-To: <135874.patch.60f4fa1efbec@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev> <135874.patch.60f4fa1efbec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874#discussion_r707899896
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
> @@ -0,0 +1,35 @@
> [...]
> +
> +for url_and_key in "${url_and_key_list[@]}"; do
> +  key=$(echo "$url_and_key" | cut -d' ' -f1)
> +  url=$(echo "$url_and_key" | cut -d' ' -f2)
> +  name=$(echo "$url_and_key" | cut -d' ' -f3)
> +
> +  echo "prefetching ${url}..."
> +  hash=$(nix hash to-base64 --type sha256 `nix-prefetch-url "$url" --name "$name"`)

There's also `nix to-sri`, but as long as it works it seems fine to me either way!
