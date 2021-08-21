From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sat, 21 Aug 2021 10:53:52 +0000
Message-ID: <133537.rc693339585@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r693339585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-nonfree/default.nix b/pkgs/misc/cups/drivers/foomatic-db-nonfree/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # use a package-specific subdirectory to avoid
> +  # conflicts with other ppd-containing packages
> +  postInstall = ''
> +    test -d "${placeholder "out"}/share/foomatic/db/source/PPD"
> +    mkdir -vp "${placeholder "out"}/share/cups/model"
> +    ln -vs  \
> +      "${placeholder "out"}/share/foomatic/db/source/PPD"  \
> +      "${placeholder "out"}/share/cups/model/foomatic-db-nonfree"

```suggestion
    ln -vs "${placeholder "out"}/share/foomatic/db/source/PPD"  \
      "${placeholder "out"}/share/cups/model/foomatic-db-nonfree"
```
