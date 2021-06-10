From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] whitesur-icon-theme: init at 2021-05-20
Date: Thu, 10 Jun 2021 18:42:54 +0000
Message-ID: <126491.rc649435407@nixpkgs.nixlore.dev>
In-Reply-To: <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
References: <126491@nixpkgs.nixlore.dev> <126491.patch.f976ba7bd08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126491#discussion_r649435407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/whitesur-icon-theme/default.nix b/pkgs/data/icons/whitesur-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ln -sf $out/share/icons/WhiteSur-dark/animations  $out/share/icons/WhiteSur-dark/animations@2x
> +    ln -sf $out/share/icons/WhiteSur-dark/apps        $out/share/icons/WhiteSur-dark/apps@2x
> +    ln -sf $out/share/icons/WhiteSur-dark/categories  $out/share/icons/WhiteSur-dark/categories@2x
> +    ln -sf $out/share/icons/WhiteSur-dark/devices     $out/share/icons/WhiteSur-dark/devices@2x
> +    ln -sf $out/share/icons/WhiteSur-dark/emblems     $out/share/icons/WhiteSur-dark/emblems@2x
> +    ln -sf $out/share/icons/WhiteSur-dark/mimes       $out/share/icons/WhiteSur-dark/mimes@2x
> +    ln -sf $out/share/icons/WhiteSur-dark/places      $out/share/icons/WhiteSur-dark/places@2x
> +    ln -sf $out/share/icons/WhiteSur-dark/status      $out/share/icons/WhiteSur-dark/status@2x

This could be simplified with

```suggestion
    for f in actions animations apps categories devices emblems mimes places status; do
      ln -sf $out/share/icons/WhiteSur-dark/$f $out/share/icons/WhiteSur-dark/$f@2x
    done
```
