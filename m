From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Fri, 29 Jul 2022 17:23:24 +0000
Message-ID: <182618.rc933477403@nixpkgs.nixlore.dev>
In-Reply-To: <182618.patch.6a0555be7b77@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.patch.6a0555be7b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r933477403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -125,10 +129,37 @@ stdenv.mkDerivation rec {
> [...]
> +        {
> +          inherit src;
> +          nativeBuildInputs = [
> +            git
> +            coccinelle
> +          ];
> +        }
> +        ''

```suggestion
      runCommand "hardcode-gsettings.patch" {
        inherit src;
        nativeBuildInputs = [
          git
          coccinelle
        ];
      } ''
```
or is nixpkgs-fmt undoing this?
