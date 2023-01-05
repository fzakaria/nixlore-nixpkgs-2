From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.htop: fix build
Date: Thu, 05 Jan 2023 00:46:10 +0000
Message-ID: <209111.rc1062000770@nixpkgs.nixlore.dev>
In-Reply-To: <209111.patch.ab5a0dbfe94e@nixpkgs.nixlore.dev>
References: <209111@nixpkgs.nixlore.dev> <209111.patch.ab5a0dbfe94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209111#discussion_r1062000770
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -33,8 +34,7 @@ stdenv.mkDerivation rec {
>    postFixup =
>      let
>        optionalPatch = pred: so: lib.optionalString pred "patchelf --add-needed ${so} $out/bin/htop";
> -    in
> -    ''
> +    in lib.optionalString (!stdenv.hostPlatform.isStatic) ''

```suggestion
    in lib.optionalString systemdSupport ''
```

avoid the repetion on condition (you omitted stdenv.isLinux)
