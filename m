From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Sat, 16 Sep 2023 01:04:22 +0000
Message-ID: <252047.rc1327881251@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1326634051@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1326634051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1327881251
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -40,17 +42,21 @@
> [...]
> -  RSTUDIO_VERSION_MINOR  = "07";
> -  RSTUDIO_VERSION_PATCH  = "1";
> -  RSTUDIO_VERSION_SUFFIX = "+554";
> +  version =
> +          RSTUDIO_VERSION_MAJOR +
> +    "." + RSTUDIO_VERSION_MINOR +
> +    "." + RSTUDIO_VERSION_PATCH +
> +          RSTUDIO_VERSION_SUFFIX;

Nothing as such, it's functionally equivalent after all. The interpolated version is easier to read though.
