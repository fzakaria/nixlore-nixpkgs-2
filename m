From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vscode-extensions: 2021-10-02
Date: Sun, 03 Oct 2021 02:37:16 +0000
Message-ID: <140326.rc720757628@nixpkgs.nixlore.dev>
In-Reply-To: <140326.patch.181c5e69d52c@nixpkgs.nixlore.dev>
References: <140326@nixpkgs.nixlore.dev> <140326.patch.181c5e69d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140326#discussion_r720757628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -41,13 +41,13 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
>    };
>  
>    vsix = fetchurl {
>      name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
>      url = "https://github.com/microsoft/vscode-python/releases/download/${mktplcRef.version}/ms-python-release.vsix";
> -    sha256 = "0y2HN4WGYUUXBfqp8Xb4oaA0hbLZmE3kDUXMBAOjvPQ=";
> +    sha256 = "sha256-AkwvslTEuqMDBcjReUtcAi1bnobH0SajmWwlcoCQu4A=";
>    };

This needs

```
patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/share/vscode/extensions/ms-python.python/languageServer.0.5.30/libcoreclrtraceptprovider.so
``` 
in postPatch. Not sure if the languageServer version can be a * or needs to be expanded before.
