From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Wed, 23 Mar 2022 03:34:54 +0000
Message-ID: <165216.rc832816579@nixpkgs.nixlore.dev>
In-Reply-To: <165216.patch.a06d5deedc1b@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev> <165216.patch.a06d5deedc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#discussion_r832816579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -45,12 +46,14 @@ stdenv.mkDerivation rec {
>      export HOME="$NIX_BUILD_ROOT"
>    '';
>  
> +  # Fontconfig error: Cannot load default config file: No such file: (null)
> +  FONTCONFIG_FILE="${fontconfig.out}/etc/fonts/fonts.conf";

```suggestion
  FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
```
