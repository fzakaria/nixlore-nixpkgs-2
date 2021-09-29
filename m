From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 13:54:58 +0000
Message-ID: <139887.rc718540489@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718540489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,115 +1,183 @@
> [...]
> -      popd
> -    '';
> +  postInstall = ''
> +    mkdir $out/share
> +    cp -r ${desktopItem}/share/applications $out/share
> +    mkdir $out/share/icons
> +    ln $out/lib/rstudio/rstudio.png $out/share/icons
> +    mkdir $out/bin

```suggestion
    mkdir -p $out/share/icons $out/bin
    cp -r ${desktopItem}/share/applications $out/share
    ln $out/lib/rstudio/rstudio.png $out/share/icons
```
