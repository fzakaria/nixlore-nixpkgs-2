From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g810-led: init at 0.4.2
Date: Wed, 16 Dec 2020 20:01:13 +0000
Message-ID: <92119.rc544585012@nixpkgs.nixlore.dev>
In-Reply-To: <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
References: <92119@nixpkgs.nixlore.dev> <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92119#discussion_r544585012
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/g810-led/default.nix b/pkgs/misc/g810-led/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --replace "/usr" $out \
> +      --replace "/etc/g810-led/profile" "${profile}"
> +    install -D udev/g810-led.rules $out/etc/udev/rules.d/90-g810-led.rules
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Linux LED controller for Logitech G213, G410, G413, G512, G513, G610, G810, G815, G910 and GPRO Keyboards";
> +    homepage = src.meta.homepage;

Nit:

```suggestion
    inherit (src.meta) homepage;
```
