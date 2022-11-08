From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: allow building with pthread support
Date: Tue, 08 Nov 2022 11:48:05 +0000
Message-ID: <194443.rc1016514291@nixpkgs.nixlore.dev>
In-Reply-To: <194443.patch.dd62635d97eb@nixpkgs.nixlore.dev>
References: <194443@nixpkgs.nixlore.dev> <194443.patch.dd62635d97eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194443#discussion_r1016514291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfs/default.nix b/pkgs/development/libraries/libnfs/default.nix
> @@ -13,6 +13,17 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/sahlberg/libnfs/commit/34d6fe37e986da5b0ced86cd028a88e482537d5a.patch";
> +      sha256 = "sha256-i7mi+TVdkLb4MztT5Ic/Q8XBIWk9lo8v5bNjHOr6LaI=";
> +    })
> +  ];
> +
> +  configureFlags = []
> +    ++ lib.optional (enableMultithreading) "--enable-pthread";

```suggestion
  configureFlags = lib.optional enableMultithreading "--enable-pthread";
```
