From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Mon, 07 Jun 2021 09:38:21 +0000
Message-ID: <125156.rc646428229@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r646428229
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/libqofono/default.nix b/pkgs/tools/networking/libqofono/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rev = version;
> +    sha256 = "1ly5aj412ljcjvhqyry6nhiglbzzhczsy1a6w4i4fja60b2m1z45";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./0001-NixOS-provide-mobile-broadband-provider-info-path.patch;
> +      mobile_broadband_provider_info = mobile-broadband-provider-info;

I would prefer changing the name in the patches to use
```suggestion
      inherit mobile-broadband-provider-info;
```
but that's up to you.
