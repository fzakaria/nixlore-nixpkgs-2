From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Tue, 18 Jul 2023 22:22:46 +0000
Message-ID: <243088.rc1267355126@nixpkgs.nixlore.dev>
In-Reply-To: <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.patch.a37e23c8caef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1267355126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -122,19 +129,29 @@ mkDerivation {
> [...]
> +
> +  dontWrapQtApps = true;
> +  postFixup = ''
> +    for program in $out/libexec/*;do
> +      wrapQtApp "$program"
> +    done
> +
> +    for program in $out/bin/*;do

```suggestion
    for program in $out/libexec/*; do
      wrapQtApp "$program"
    done

    for program in $out/bin/*; do
```
