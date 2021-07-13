From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termius: switch to a official source
Date: Tue, 13 Jul 2021 20:29:48 +0000
Message-ID: <130048.rc669087500@nixpkgs.nixlore.dev>
In-Reply-To: <130048.rc668655206@nixpkgs.nixlore.dev>
References: <130048@nixpkgs.nixlore.dev> <130048.rc668655206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130048#discussion_r669087500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
> @@ -12,12 +12,11 @@
> [...]
> -  version = "7.15.1";
> +  version = "7.16.0";
>  
>    src = fetchurl {
> -    # Termius switched to using non-versioned downloads https://s3.amazonaws.com/termius.desktop.autoupdate/linux/Termius.deb
> -    url = "https://web.archive.org/web/20210710174019/https://s3.amazonaws.com/termius.desktop.autoupdate/linux/Termius.deb";
> -    sha256 = "16zc7ywz3hl1awkc4wk0rd94nsy55l98j2yzfdxcjiixky4gk8wn";
> +    url = "https://deb.termius.com/pool/main/t/termius-app/termius-app_${version}_amd64.deb";

```suggestion
    # find the latest version by
    # curl https://deb.termius.com/dists/squeeze/main/binary-amd64/Packages
    url = "https://deb.termius.com/pool/main/t/termius-app/termius-app_${version}_amd64.deb";
```
