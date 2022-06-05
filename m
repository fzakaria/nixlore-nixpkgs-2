From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Sun, 05 Jun 2022 11:13:15 +0000
Message-ID: <126481.rc889680660@nixpkgs.nixlore.dev>
In-Reply-To: <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r889680660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  preFixup = ''
> +    declare -a makeWrapperArgs=(
> +      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
> +    )
> +    gappsWrapperArgs+=(
> +      # Thumbnailers
> +      --prefix XDG_DATA_DIRS : "${ lib.makeSearchPath "share" [ gdk-pixbuf librsvg shared-mime-info ] }"

```suggestion
      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ gdk-pixbuf librsvg shared-mime-info ]}"
```
