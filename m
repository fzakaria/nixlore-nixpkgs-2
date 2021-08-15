From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdoc: fix build on darwin
Date: Sun, 15 Aug 2021 08:54:27 +0000
Message-ID: <134141.rc689055856@nixpkgs.nixlore.dev>
In-Reply-To: <134141.patch.fb5893edbab3@nixpkgs.nixlore.dev>
References: <134141@nixpkgs.nixlore.dev> <134141.patch.fb5893edbab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134141#discussion_r689055856
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/catdoc/default.nix b/pkgs/tools/text/catdoc/default.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # Remove INSTALL file on Darwin to avoid `make` misinterpret it as up-to-date
> +  # target on case-insensitive filesystems.
> +  preInstall = lib.optionalString stdenv.isDarwin ''

I don't think it has any disadvantages to do this everywhere. This way we avoid bitrot.

```suggestion
  preInstall = ''
```
