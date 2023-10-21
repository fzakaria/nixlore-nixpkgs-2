From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Sat, 21 Oct 2023 15:17:36 +0000
Message-ID: <260903.rc1367745770@nixpkgs.nixlore.dev>
In-Reply-To: <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
References: <260903@nixpkgs.nixlore.dev> <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260903#discussion_r1367745770
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    libxcrypt
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "BINDIR=/bin"
> +    "DEVEL_LIBDIR=/lib"
> +    "INCLUDEDIR=/include"

```suggestion
    "BINDIR=${placeholder "out"}/bin"
    "DEVEL_LIBDIR=${placeholder "out"}/lib"
    "INCLUDEDIR=${placeholder "out"}/include"
```
