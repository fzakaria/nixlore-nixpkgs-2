From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saleae-logic-2: 2.3.33 -> 2.3.37 + add lib dependencies
Date: Thu, 16 Sep 2021 18:26:41 +0000
Message-ID: <136496.rc710371283@nixpkgs.nixlore.dev>
In-Reply-To: <136496.patch.29a24106beb8@nixpkgs.nixlore.dev>
References: <136496@nixpkgs.nixlore.dev> <136496.patch.29a24106beb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136496#discussion_r710371283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic-2/default.nix b/pkgs/development/tools/misc/saleae-logic-2/default.nix
> @@ -1,21 +1,60 @@
> [...]
>    src = fetchurl {
>      url = "https://downloads.saleae.com/logic2/Logic-${version}-master.AppImage";
> -    sha256 = "09vypl03gj58byk963flskzkhl4qrd9qw1kh0sywbqnzbzvj5cgm";
> +    sha256 = "0jclzd4s1r6h2p1r0vhmzz3jnwpp7d41g70lcamrsxidxrmm8d45";
>    };
> +  xdg_dirs = builtins.concatStringsSep ":" [
> +    "${gtk3}/share/gsettings-schemas/${gtk3.name}"
> +  ];

This is one entry. We don't need this function.
