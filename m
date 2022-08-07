From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dbus-broker: 29 -> 31, use external c-util dependencies
Date: Sun, 07 Aug 2022 14:42:26 +0000
Message-ID: <173007.rc939678763@nixpkgs.nixlore.dev>
In-Reply-To: <173007.rc900042967@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev> <173007.rc900042967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007#discussion_r939678763
X-GitHub-Login: peterhoeg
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

They are definitely buildInputs. I'm so sorry, I didn't see this PR before I made #185562. Do you want to update this PR or should we just go ahead and use mine?
