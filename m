From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: remove `with lib;` and friends
Date: Sun, 24 Sep 2023 14:07:26 +0000
Message-ID: <257091.rc1335182730@nixpkgs.nixlore.dev>
In-Reply-To: <257091.patch.a28c8b7a5f01@nixpkgs.nixlore.dev>
References: <257091@nixpkgs.nixlore.dev> <257091.patch.a28c8b7a5f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257091#discussion_r1335182730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgbinder/default.nix b/pkgs/development/libraries/libgbinder/default.nix
> @@ -42,11 +42,11 @@ stdenv.mkDerivation rec {
> [...]
>      description = "GLib-style interface to binder";
>      homepage = "https://github.com/mer-hybris/libgbinder";
> -    license = licenses.bsd3;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ mcaju ];
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ lib.maintainers.mcaju ];

```suggestion
    maintainers = with maintainers; [ mcaju ];
```
this is actually better when having multiple maintainers because it avoids repetition.
