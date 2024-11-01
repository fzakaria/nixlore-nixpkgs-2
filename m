From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtfedit: init at 1.3.3
Date: Fri, 01 Nov 2024 12:03:27 +0000
Message-ID: <258646.rc1825744481@nixpkgs.nixlore.dev>
In-Reply-To: <258646.patch.54c06b3aa66a@nixpkgs.nixlore.dev>
References: <258646@nixpkgs.nixlore.dev> <258646.patch.54c06b3aa66a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258646#discussion_r1825744481
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtfedit/package.nix b/pkgs/by-name/vt/vtfedit/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    mkdir -p $out/share/lib
> +    mkdir -p $out/share/mime/packages
> +
> +    substitute ${./vtfedit.bash} $out/bin/vtfedit \
> +      --replace "@out@" "${placeholder "out"}" \
> +      --replace "@path@" "${lib.makeBinPath [wine winetricks]}"

```suggestion
      --replace-fail "@out@" "${placeholder "out"}" \
      --replace-fail "@path@" "${lib.makeBinPath [wine winetricks]}"
```
