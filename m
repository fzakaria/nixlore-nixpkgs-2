From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: remove need for overrideAttrs
Date: Thu, 10 Feb 2022 22:55:44 +0000
Message-ID: <158850.rc804206223@nixpkgs.nixlore.dev>
In-Reply-To: <158850.patch.f157f2d0fdff@nixpkgs.nixlore.dev>
References: <158850@nixpkgs.nixlore.dev> <158850.patch.f157f2d0fdff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158850#discussion_r804206223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -64,7 +67,4 @@ in {
>      + ''
>        chmod 755 "$out"
>      '';
> -} // removeAttrs args [ "stripRoot" "extraPostFetch" "extension" ])).overrideAttrs (x: {
> -  # Hackety-hack: we actually need unzip hooks, too
> -  nativeBuildInputs = x.nativeBuildInputs ++ [ unzip ];
> -})
> +} // removeAttrs args [ "stripRoot" "extraPostFetch" "extension" ]))

```suggestion
} // removeAttrs args [ "stripRoot" "extraPostFetch" "extension" "nativeBuildInputs" ]))
```
