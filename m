From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dbus-broker: 29 -> 31, use external c-util dependencies
Date: Fri, 17 Jun 2022 11:48:24 +0000
Message-ID: <173007.rc900042967@nixpkgs.nixlore.dev>
In-Reply-To: <173007.patch.4deda20cf3db@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev> <173007.patch.4deda20cf3db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007#discussion_r900042967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dbus-broker/default.nix b/pkgs/os-specific/linux/dbus-broker/default.nix
> @@ -1,19 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1v904wcf4wsysagbg02177slwaqh1ps1qqa2ayab8ljxdv0bbnvx";
>    };
>  
> -  nativeBuildInputs = [ docutils meson ninja pkg-config ];
> +  nativeBuildInputs = [
> +    docutils meson ninja pkg-config
> +    c-stdaux c-list c-utf8 c-rbtree c-shquote c-ini c-dvar

You are sure this are not buildInputs?
