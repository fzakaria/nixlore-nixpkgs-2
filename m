From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: fix darwin build
Date: Sun, 21 May 2023 12:17:33 +0000
Message-ID: <233136.rc1199755623@nixpkgs.nixlore.dev>
In-Reply-To: <233136.patch.6a18e4b8a4ec@nixpkgs.nixlore.dev>
References: <233136@nixpkgs.nixlore.dev> <233136.patch.6a18e4b8a4ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233136#discussion_r1199755623
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -81,11 +82,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>      libiconv
> +    System
>      UserNotifications
>    ];
>  
>    buildFeatures = [ "distro-defaults" ];
>  
> +  NIX_LDFLAGS = lib.optional stdenv.isDarwin "-framework System";

```suggestion
  env.NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework System";
```
