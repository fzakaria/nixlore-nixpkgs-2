From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 28 Feb 2022 12:04:52 +0000
Message-ID: <161788.rc815829727@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.3ec2fd8203d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r815829727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -33,14 +35,17 @@ mkDerivation rec {
> [...]
>  
> +    sed -e "s,pkexec calamares,pkexec $out/bin/calamares," \
> +        -i calamares.desktop
> +
>      sed -e 's,/usr/share/zoneinfo,${tzdata}/share/zoneinfo,' \
> -        -i src/modules/locale/SetTimezoneJob.cpp
> +        -i src/modules/locale/SetTimezoneJob.cpp \
> +        -i src/libcalamares/locale/TimeZone.cpp \

```suggestion
        -i src/libcalamares/locale/TimeZone.cpp
```
