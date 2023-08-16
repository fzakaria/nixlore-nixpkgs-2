From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: disable Python for static builds
Date: Wed, 16 Aug 2023 04:54:41 +0000
Message-ID: <248412.rc1295377666@nixpkgs.nixlore.dev>
In-Reply-To: <248412.patch.d16b0690f8f7@nixpkgs.nixlore.dev>
References: <248412@nixpkgs.nixlore.dev> <248412.patch.d16b0690f8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248412#discussion_r1295377666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
> @@ -4,7 +4,7 @@
>  , flex
>  , bison
>  , libxml2
> -, python
> +, pythonSupport ? !stdenv.hostPlatform.isStatic, python

```suggestion
, pythonSupport ? stdenv.hostPlatform.hasSharedLibraries, python
```

`isStatic` is a bit confusingly-named... it is true only for `pkgsStatic`, not for platforms which lack a dynamic linker in the first place.  I'm not sure if Python works on any of those, though.
