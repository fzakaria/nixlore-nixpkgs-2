From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Thu, 03 Nov 2022 18:44:01 +0000
Message-ID: <196133.rc1013281228@nixpkgs.nixlore.dev>
In-Reply-To: <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev> <196133.patch.cd09fd59c704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#discussion_r1013281228
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -31,19 +42,33 @@ in
> [...]
> +      ./patches/flutter3/disable-auto-update.patch
> +      ./patches/flutter3/git-dir.patch
> +      (if stdenv.hostPlatform.isLinux then
> +        ./patches/flutter3/move-cache-linux.patch
> +      else
> +        ./patches/flutter3/move-cache-darwin.patch
> +      )
> +    ];

```suggestion
    patches = [
      ./patches/flutter3/disable-auto-update.patch
      ./patches/flutter3/git-dir.patch
    ]
    ++ lib.optional stdenv.hostPlatform.isLinux ./patches/flutter3/move-cache-linux.patch
    ++ lib.optional stdenv.hostPlatform.isDarwin ./patches/flutter3/move-cache-darwin.patch;
```
