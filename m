From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:47:44 +0000
Message-ID: <209870.rc1093813097@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093813097
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -4,6 +4,7 @@
>  , withGd ? false
>  , withLibcrypt? false
>  , buildPackages
> +, enableCopyLibGccHack ? !stdenv.enableGccExternalBootstrapForStdenv or false

Making these things optional makes it very hard to reason about the system various configurations.

Is there a table or something that describes where `libgcc_s.so` is expected to be present in various configurations and where those configurations encounter?
