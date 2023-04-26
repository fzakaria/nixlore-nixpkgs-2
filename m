From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frei0r: 1.7.0 -> 1.8.0, and fix/add cudaSupport
Date: Wed, 26 Apr 2023 11:36:23 +0000
Message-ID: <226666.rc1177748762@nixpkgs.nixlore.dev>
In-Reply-To: <226666.rc1177392532@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev> <226666.rc1177392532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666#discussion_r1177748762
X-GitHub-Login: Philipp-M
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

Hmm I have just copied this part from a different package. Just read though, that CUDA has support for ARM as well. I'm not sure about the support in NixOS though. I can remove the platform check, it isn't used in many packages it seems.
