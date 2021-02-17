From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdfview: 2.14 -> 3.1.2
Date: Wed, 17 Feb 2021 00:25:59 +0000
Message-ID: <113349.rc577232778@nixpkgs.nixlore.dev>
In-Reply-To: <113349.patch.a419187458c4@nixpkgs.nixlore.dev>
References: <113349@nixpkgs.nixlore.dev> <113349.patch.a419187458c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113349#discussion_r577232778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -52,7 +56,9 @@ stdenv.mkDerivation rec {
> [...]
>      szip
>      zlib
> -  ] ++ lib.optionals uselibtirpc [
> +  ]
> +  ++ lib.optional javaSupport jdk
> +  ++ lib.optionals uselibtirpc [
>      libtirpc
>    ];

```suggestion
  ] ++ lib.optional javaSupport jdk
  ++ lib.optional uselibtirpc libtirpc;
```
