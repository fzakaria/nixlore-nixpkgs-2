From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-catwalk: adopt rust rewrite
Date: Thu, 31 Aug 2023 01:31:46 +0000
Message-ID: <252312.rc1311000187@nixpkgs.nixlore.dev>
In-Reply-To: <252312.patch.0f25224224e9@nixpkgs.nixlore.dev>
References: <252312@nixpkgs.nixlore.dev> <252312.patch.0f25224224e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252312#discussion_r1311000187
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/catppuccin-catwalk/default.nix b/pkgs/development/tools/misc/catppuccin-catwalk/default.nix
> @@ -1,41 +1,37 @@
> [...]
> -      --replace 'Pillow = "^' 'Pillow = ">='
> -  '';
> -
> -  nativeBuildInputs = with python3.pkgs; [
> -    poetry-core
> -  ];
> +  buildAndTestSubdir = "catwalk";
> +  cargoLock.lockFile = "${src}/Cargo.lock";

```suggestion
  cargoHash = "sha256-KoxivYLzJEjWbxIkizrMpmVwUF7bfVxl13H774lzQRg=";
```
We can use cargoHash here.
