From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frei0r: 1.7.0 -> 1.8.0, and fix/add cudaSupport
Date: Wed, 26 Apr 2023 12:00:15 +0000
Message-ID: <226666.rc1177772037@nixpkgs.nixlore.dev>
In-Reply-To: <226666.rc1177392532@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev> <226666.rc1177392532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666#discussion_r1177772037
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
> @@ -1,26 +1,34 @@
> [...]
> +, stdenv
> +, fetchurl
> +, cairo
> +, cmake
> +, opencv
> +, pcre
> +, pkg-config
> +, cudaSupport ? (config.cudaSupport or false) && stdenv.hostPlatform.isx86_64

Unless you have good reason to believe it's broken on some platform, do not explicitly exclude it.

```suggestion
, cudaSupport ? config.cudaSupport or false
```
