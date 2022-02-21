From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 21 Feb 2022 13:08:12 +0000
Message-ID: <161221.rc811112070@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r888635175@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r888635175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r811112070
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +###
> +, libX11,
> +libXext,
> +libXrandr,
> +freetype,
> +fontconfig,
> +libXrender,
> +libXinerama, autoPatchelfHook, libGL,

Please stay consistent with one parameter per line. Also the convention is to have the comma at the start of each line. This keeps diffs cleaner when new parameters are added at the end of the list as the diff does not need to change the previous line just to add a comma. (this is also an exception to the indent rule, the commas and parameters are not indented here)

i.e.:
```
{ lib
, stdenv
, fetchurl
```
and so on
