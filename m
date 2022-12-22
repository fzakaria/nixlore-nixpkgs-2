From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libax25: init at 0.0.12-rc5
Date: Thu, 22 Dec 2022 21:25:51 +0000
Message-ID: <205376.rc1055862718@nixpkgs.nixlore.dev>
In-Reply-To: <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
References: <205376@nixpkgs.nixlore.dev> <205376.patch.1cef8e5acbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205376#discussion_r1055862718
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libax25/default.nix b/pkgs/development/libraries/libax25/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ glibc ] ++ lib.optional static [ glibc.static ];
> +
> +  # Due to recent unsolvable administrative domain problems with linux-ax25.org,
> +  # the new domain is linux-ax25.in-berlin.de
> +  src = fetchTarball {
> +    url = "https://linux-ax25.in-berlin.de/pub/ax25-lib/libax25-${version}.tar.gz";
> +    sha256 = "1xnxab6n8w8b00dmg5idb6xwqs3llqsl0wv6s3xkf72pn1p1f7k5";
> +  };

```suggestion
  src = fetchzip {
    url = "https://linux-ax25.in-berlin.de/pub/ax25-lib/libax25-${version}.tar.gz";
    hash = "sha256-ZR4XbrBXHDf70GZzQDWmdGjMu1ktllcbAAtxZM1S3fY=";
  };
```

You can't use the builtin `fetchTarball` in restricted eval. Please use `fetchzip` instead.
