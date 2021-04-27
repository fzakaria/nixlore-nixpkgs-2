From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-icon-theme: init at 2021-01-21
Date: Tue, 27 Apr 2021 12:49:21 +0000
Message-ID: <120660.rc621175692@nixpkgs.nixlore.dev>
In-Reply-To: <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
References: <120660@nixpkgs.nixlore.dev> <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120660#discussion_r621175692
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tela-icon-theme/default.nix b/pkgs/data/icons/tela-icon-theme/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dontDropIconThemeCache = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    patchShebangs install.sh
> +    mkdir -p $out/share/icons
> +    ./install.sh -a -d $out/share/icons

```suggestion
    ./install.sh -a -d $out/share/icons
    jdupes -l -r $out/share/icons
```
Use `jdupes` to make relative symlinks for duplicates w/o prompting, and for every directory, process its subdirectories too.
