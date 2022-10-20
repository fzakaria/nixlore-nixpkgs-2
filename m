From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 9.0.1 -> 9.1.1
Date: Thu, 20 Oct 2022 05:17:05 +0000
Message-ID: <196807.rc1000151463@nixpkgs.nixlore.dev>
In-Reply-To: <196807.patch.c19ad1063f09@nixpkgs.nixlore.dev>
References: <196807@nixpkgs.nixlore.dev> <196807.patch.c19ad1063f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196807#discussion_r1000151463
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -9,17 +9,16 @@
> [...]
> +    sha256 = "sha256-0WI05bfnCKjsUJJyurnouVE/wkCJZ+6DStQMPBNI+Bs=";
>    };
>  
> -  cargoPatches = [ ./darwin-cargo-lock.patch ];
> -  cargoSha256 = "sha256-rkcEF/INNVn9K4p0/1M++l6lnjtZp1Srx57gkaqcKek=";
> +  cargoSha256 = "sha256-EVnH1YT5ivuBhhd54sho/1x4ZPhrdrWjE40FGL9HXRc=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ Cocoa Foundation ];

Also need to add `AppKit` to
 arguments and `all-packages.nix`

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ AppKit Cocoa Foundation ];

  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [ "-framework" "AppKit" ];
```
