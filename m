From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 28 Sep 2020 23:18:47 +0000
Message-ID: <95831.rc496287024@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r496287024
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,146 @@
> [...]
> +    sha256 = "037z0y32k1gdda192y5qn5hi7wp8wyap44mkjlklrgcqkmlcylb9";
> +  };
> +
> +  preConfigure =
> +    ''
> +      export RSTUDIO_VERSION_MAJOR=${verMajor}
> +      export RSTUDIO_VERSION_MINOR=${verMinor}
> +      export RSTUDIO_VERSION_PATCH=${verPatch}

instead of breaking out the version into 3 distinct items, then reconstructing them, you could just define "version" and then do
```suggestion
  preConfigure = with lib.versions;
    ''
      export RSTUDIO_VERSION_MAJOR=${major version}
      export RSTUDIO_VERSION_MINOR=${minor version}
      export RSTUDIO_VERSION_PATCH=${patch version}
```

This would also make updating the package easier
