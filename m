From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmware-updater: update hashes
Date: Tue, 08 Nov 2022 21:43:27 +0000
Message-ID: <200266.rc1017142467@nixpkgs.nixlore.dev>
In-Reply-To: <200266.patch.f9254f470cea@nixpkgs.nixlore.dev>
References: <200266@nixpkgs.nixlore.dev> <200266.patch.f9254f470cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200266#discussion_r1017142467
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/firmware-updater/default.nix b/pkgs/os-specific/linux/firmware/firmware-updater/default.nix
> @@ -1,13 +1,17 @@
> [...]
>  flutter2.mkFlutterApp {
>    pname = "firmware-updater";
>    version = "unstable";
>  
> -  vendorHash = "sha256-7uOiebGBcX61oUyNCi1h9KldTRTrCfYaHUQSH4J5OoQ=";
> +  vendorHash =
> +    if stdenv.system == "aarch64-linux"
> +    then "sha256-2eleXBlg2jxDDBF5rInyqZa3n14X6UdQn6ND7FTieVA="

```suggestion
    then "sha256-+ACmcIKXtGtaYBuwc7jY9hEdIS9qxQCbuxRKJQohX5A="
```
got this value through ofborg compared to local one
