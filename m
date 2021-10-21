From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvacious: 0.14 -> 0.15
Date: Thu, 21 Oct 2021 21:33:42 +0000
Message-ID: <139795.rc734061795@nixpkgs.nixlore.dev>
In-Reply-To: <139795.patch.14d0e5ad9f12@nixpkgs.nixlore.dev>
References: <139795@nixpkgs.nixlore.dev> <139795.patch.14d0e5ad9f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139795#discussion_r734061795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -1,32 +1,47 @@
> [...]
> -      --replace "xclip" "${xclip}/bin/xclip"
> +      --replace "require('osd_styler')" "dofile('"$out/share/mpv/scripts/mpvacious/osd_styler.lua"')" \
> +  '' + lib.optionalString waylandSupport ''
> +      --replace "'wl-copy'" "'${wl-clipboard}/bin/wl-copy'" \
> +  '' + lib.optionalString x11Support ''
> +      --replace "xclip" "${xclip}/bin/xclip" \
> +  '' + ''
> +      --replace "'curl'" "'${curl}/bin/curl'"

```suggestion
      --replace "require('osd_styler')" "dofile('"$out/share/mpv/scripts/mpvacious/osd_styler.lua"')" \
      --replace "'wl-copy'" "'${wl-clipboard}/bin/wl-copy'" \
      --replace "xclip" "${xclip}/bin/xclip" \
      --replace "'curl'" "'${curl}/bin/curl'"
```
