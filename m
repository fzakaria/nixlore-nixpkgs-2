From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Fri, 19 Mar 2021 20:26:00 +0000
Message-ID: <116953.rc597955523@nixpkgs.nixlore.dev>
In-Reply-To: <116953.patch.7f91827debe0@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.patch.7f91827debe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r597955523
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -17,7 +42,9 @@ let
>          rev = "refs/tags/${version}";
>        };
>  
> -      inherit prePatch;
> +      prePatch = args.prePatch or (''
> +        sed -i -e 's|"neko"|"${neko}/bin/neko"|g' extra/haxelib_src/src/haxelib/client/Main.hx

```suggestion
        substituteInPlace extra/haxelib_src/src/haxelib/client/Main.hx \
          --replace '"neko"' '"${neko}/bin/neko"'
```
