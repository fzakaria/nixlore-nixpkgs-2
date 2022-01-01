From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: fix module functionality
Date: Sat, 01 Jan 2022 09:52:40 +0000
Message-ID: <151508.rc777097283@nixpkgs.nixlore.dev>
In-Reply-To: <151508.patch.ac01b627811e@nixpkgs.nixlore.dev>
References: <151508@nixpkgs.nixlore.dev> <151508.patch.ac01b627811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151508#discussion_r777097283
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -37,10 +37,14 @@ mkDerivation rec {
>          -i com.github.calamares.calamares.policy
>  
>      sed -e 's,/usr/share/zoneinfo,${tzdata}/share/zoneinfo,' \
> -        -i src/modules/locale/SetTimezoneJob.cpp
> +        -i src/modules/locale/SetTimezoneJob.cpp \
> +        -i src/modules/locale/Tests.cpp \
> +        -i src/libcalamares/locale/TimeZone.cpp \
> +        -i src/libcalamares/locale/zone-extractor.py

And actually I think this is also just a code generator of [`src/libcalamares/locale/ZoneData_p.cxxtr`](https://github.com/calamares/calamares/blob/calamares/src/libcalamares/locale/ZoneData_p.cxxtr).
