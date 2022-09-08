From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Thu, 08 Sep 2022 01:21:08 +0000
Message-ID: <176819.rc965420426@nixpkgs.nixlore.dev>
In-Reply-To: <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r965420426
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    [
> +      dbus
> +      dconf
> +      glib
> +      pciutils
> +      zlib
> +    ]
> +    ++ lib.optionals (enableChafa) [ chafa ]

The brackets around `enableChafa` don't do anything here. Also, you can use `lib.optional` instead so you don't need to create a list.
```suggestion
    ++ lib.optional enableChafa chafa
```
same goes for the others.
