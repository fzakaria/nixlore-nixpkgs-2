From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Wed, 22 Sep 2021 20:26:43 +0000
Message-ID: <95831.rc714284755@nixpkgs.nixlore.dev>
In-Reply-To: <95831.r761371990@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.r761371990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r714284755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,145 @@
> [...]
> +    url = "https://s3.amazonaws.com/rstudio-buildtools/gin-${ginVer}.zip";
> +    sha256 = "16jzmljravpz6p2rxa87k5f7ir8vs7ya75lnfybfajzmci0p13mr";
> +  };
> +
> +  gwtSrc = fetchurl {
> +    url = "https://s3.amazonaws.com/rstudio-buildtools/gwt-${gwtVer}.zip";
> +    sha256 = "19x000m3jwnkqgi6ic81lkzyjvvxcfacw2j0vcfcaknvvagzhyhb";
> +  };

Please move this to the let in, we do not want it as an env.
