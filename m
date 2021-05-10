From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build on darwin
Date: Mon, 10 May 2021 19:37:06 +0000
Message-ID: <122475.rc629631937@nixpkgs.nixlore.dev>
In-Reply-To: <122475.patch.6543ad4db0cc@nixpkgs.nixlore.dev>
References: <122475@nixpkgs.nixlore.dev> <122475.patch.6543ad4db0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122475#discussion_r629631937
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
>        src = ./0001-add-placeholder-for-nm.patch;
>        nm = "${stdenv.cc.targetPrefix}nm";
>      })
> +    ./0002-fix-darwin-build.patch
>    ];

```suggestion
  ] ++ lib.optional stdenv.isDarwin ./0002-fix-darwin-build.patch;
```
