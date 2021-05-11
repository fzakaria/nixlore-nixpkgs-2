From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: add missing dependencies when on darwin
Date: Tue, 11 May 2021 15:58:17 +0000
Message-ID: <122508.rc630313407@nixpkgs.nixlore.dev>
In-Reply-To: <122508.patch.ea46e09c339a@nixpkgs.nixlore.dev>
References: <122508@nixpkgs.nixlore.dev> <122508.patch.ea46e09c339a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122508#discussion_r630313407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
> @@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.IOKit;
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [darwin.apple_sdk.frameworks.IOKit libiconv];

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ IOKit libiconv ];
```
Darwin shouldn't be used as an input.
