From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openorienteering-mapper:_0.9.4_=E2=86=92_0.9.5?=
Date: Sat, 13 Mar 2021 13:32:17 +0000
Message-ID: <116169.rc593751795@nixpkgs.nixlore.dev>
In-Reply-To: <116169.rc593750660@nixpkgs.nixlore.dev>
References: <116169@nixpkgs.nixlore.dev> <116169.rc593750660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116169#discussion_r593751795
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/openorienteering-mapper/default.nix b/pkgs/applications/gis/openorienteering-mapper/default.nix
> @@ -81,7 +89,8 @@ mkDerivation rec {
>        and provides a free alternative to the existing proprietary solution.
>      '';
>      homepage = "https://www.openorienteering.org/apps/mapper/";
> -    license = licenses.gpl3;
> +    changelog = "${src.meta.homepage}/releases/tag/v${version}";

You can't open the link as-is anyway (version should be filled). Generally, someone would evaluate that field from some scripting:
```sh
$ nix-instantiate --eval -A openorienteering-mapper.meta.changelog
"https://github.com/OpenOrienteering/mapper/releases/tag/v0.9.5"
```
