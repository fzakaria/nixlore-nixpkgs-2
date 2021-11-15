From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] la-capitaine-icon-theme: init at 0.6.2
Date: Mon, 15 Nov 2021 16:37:16 +0000
Message-ID: <146163.rc749497210@nixpkgs.nixlore.dev>
In-Reply-To: <146163.patch.6d4e3069fc18@nixpkgs.nixlore.dev>
References: <146163@nixpkgs.nixlore.dev> <146163.patch.6d4e3069fc18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146163#discussion_r749497210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  dontDropIconThemeCache = true;
> +
> +  postPatch = ''
> +    patchShebangs configure
> +
> +    substituteInPlace configure --replace \
> +      'DISTRO=$(format "$(lsb_release -si 2>/dev/null)")' \
> +      'DISTRO=nixos'

```suggestion
    substituteInPlace configure \
      --replace 'DISTRO=$(format "$(lsb_release -si 2>/dev/null)")' 'DISTRO=nixos'
```
This is a more stamdard formatting
