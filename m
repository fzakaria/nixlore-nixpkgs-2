From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 13:08:44 +0000
Message-ID: <114436.rc587455490@nixpkgs.nixlore.dev>
In-Reply-To: <114436.rc583781079@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.rc583781079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r587455490
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];
> +
> +  dontDropIconThemeCache = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons/${pname}
> +    cp -r * $out/share/icons/${pname}/
> +    gtk-update-icon-cache $out/share/icons/${pname} || true

The following file is the culprit:
```
BeautyLine/apps/scalable/goa-account-msn.svg'$'\n''.svg'
```
Rename it to remove the trailing garbage `'$'\n''.svg'` and `gtk-update-icon-cache` should work.

I would also suggest to open an issue upstream to fix it.
