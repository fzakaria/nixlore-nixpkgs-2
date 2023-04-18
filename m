From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: widen cross support using emulation
Date: Tue, 18 Apr 2023 22:25:09 +0000
Message-ID: <226922.rc1170624313@nixpkgs.nixlore.dev>
In-Reply-To: <226922.patch.7cb210ff6b3a@nixpkgs.nixlore.dev>
References: <226922@nixpkgs.nixlore.dev> <226922.patch.7cb210ff6b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226922#discussion_r1170624313
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
> @@ -42,35 +43,45 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  outputs = [ "out" "dev" ]
> +    ++ lib.optional (stdenv.hostPlatform.emulatorAvailable buildPackages) "devdoc";

```suggestion
    ++ lib.optional withIntrospection "devdoc";
```
