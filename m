From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchis-theme: 2021-06-25 -> 2021-12-13
Date: Thu, 21 Oct 2021 22:28:44 +0000
Message-ID: <141992.rc734087849@nixpkgs.nixlore.dev>
In-Reply-To: <141992.rc734067117@nixpkgs.nixlore.dev>
References: <141992@nixpkgs.nixlore.dev> <141992.rc734067117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141992#discussion_r734087849
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
> @@ -5,18 +5,18 @@
>  , gnome-themes-extra
>  , gtk-engine-murrine
>  , sassc
> -, accentColor ? "default"
> +, tweaks ? "" # can be "solid" "compact" "black" "primary", or concatenated

I'm not really sure how to make this work. I've tried
```nix
assert lib.assertMsg (builtins.match ''\{(solid|black|primary|compact|\ )?}'' tweaks) "test";
```
but Nix complains about invalid regular expression.
