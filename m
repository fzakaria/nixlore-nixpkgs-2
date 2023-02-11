From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.torch-bin: correct meta.platforms
Date: Sat, 11 Feb 2023 22:30:28 +0000
Message-ID: <215872.rc1103705176@nixpkgs.nixlore.dev>
In-Reply-To: <215872.patch.6615030dddd1@nixpkgs.nixlore.dev>
References: <215872@nixpkgs.nixlore.dev> <215872.patch.6615030dddd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215872#discussion_r1103705176
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -61,7 +61,7 @@ in buildPythonPackage {
>      # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
>      license = licenses.bsd3;
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    platforms = platforms.linux;
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];
```
