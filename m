From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-kcm doesn't install themes in the right folder
Date: Mon, 28 Sep 2020 12:13:22 +0000
Message-ID: <98997.c699968520@nixpkgs.nixlore.dev>
In-Reply-To: <98997@nixpkgs.nixlore.dev>
References: <98997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98997#issuecomment-699968520
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   sddm-kcm doesn't install themes in the right folder. it installs the
>   themes in / instead of the sddm/themes default directory

>   Expected behavior
>   the themes should be installed under sddm/themes.

sddm supports only a single directory through the config file which is
	/run/current-system/sw/share/sddm/themes so in order to make a theme
	available, it needs to be part of a nixos generation.

The way to achieve a different theme is explained here:

https://discourse.nixos.org/t/sddm-background-image/5495/2


The main take-aways:

1. we should disable the theme installer in sddm-kcm as sddm will not currently support the way we work (multiple directories)

2. we should have a proper interface through the module system for declaratively installing login themes


Neither of those are currently the case, so the only way around is using a hack like what is outlined in the post above.
