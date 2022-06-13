From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RStudio: 1.4.1717 -> 2022.02.3+492
Date: Mon, 13 Jun 2022 08:28:42 +0000
Message-ID: <177021.rc895457490@nixpkgs.nixlore.dev>
In-Reply-To: <177021.patch.f4c5c86fbbe2@nixpkgs.nixlore.dev>
References: <177021@nixpkgs.nixlore.dev> <177021.patch.f4c5c86fbbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177021#discussion_r895457490
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -39,16 +39,17 @@
>  
>  let
>    pname = "RStudio";
> -  version = "1.4.1717";
> -  RSTUDIO_VERSION_MAJOR = lib.versions.major version;
> -  RSTUDIO_VERSION_MINOR = lib.versions.minor version;
> -  RSTUDIO_VERSION_PATCH = lib.versions.patch version;
> +  version = "2022.02.3+492";

```suggestion
  version = "${RSTUDIO_VERSION_MAJOR}.${RSTUDIO_VERSION_MINOR}.${RSTUDIO_VERSION_PATCH}${+492}";
```

Or else we could try and fix `lib.versions`
