From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode, vscodium: 1.73.1 -> 1.74.0
Date: Sun, 11 Dec 2022 12:51:29 +0000
Message-ID: <205080.rc1045228687@nixpkgs.nixlore.dev>
In-Reply-To: <205080.patch.6d9914617f5c@nixpkgs.nixlore.dev>
References: <205080@nixpkgs.nixlore.dev> <205080.patch.6d9914617f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205080#discussion_r1045228687
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -46,12 +46,48 @@ let
> [...]
>  
> +  toExtensionJsonEntry = drv: rec {
> +    identifier = {
> +      id = "${drv.vscodeExtPublisher}.${drv.vscodeExtName}";
> +      uuid = "";
> +    };
> +
> +    version = drv.version;

This also doesn't always exist.
