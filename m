From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix paths and disable start-stop-daemon
Date: Thu, 17 Aug 2023 20:21:25 +0000
Message-ID: <249311.rc1297701268@nixpkgs.nixlore.dev>
In-Reply-To: <249311.patch.d64fc31d7e2e@nixpkgs.nixlore.dev>
References: <249311@nixpkgs.nixlore.dev> <249311.patch.d64fc31d7e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249311#discussion_r1297701268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
> @@ -14,11 +28,11 @@ stdenv.mkDerivation rec {
> [...]
>      "--disable-dselect"
> +    "--disable-start-stop-daemon"
>      "--with-admindir=/var/lib/dpkg"
>      "PERL_LIBDIR=$(out)/${perl.libPrefix}"
>      "TAR=${gnutar}/bin/tar"
>      (lib.optionalString stdenv.isDarwin "--disable-linker-optimisations")
> -    (lib.optionalString stdenv.isDarwin "--disable-start-stop-daemon")
>    ];

```suggestion
   ] ++ lib.optionals stdenv.isDarwin "--disable-linker-optimisations";
```
