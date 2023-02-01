From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 23:01:01 +0000
Message-ID: <209870.rc1093822397@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.96588eb3de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093822397
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -93,13 +93,31 @@
>    files = archLookupTable.${localSystem.system} or (if getCompatibleTools != null then getCompatibleTools
>      else (abort "unsupported platform for the pure Linux stdenv"));
>    in files
> +, enableGccExternalBootstrapForStdenv ? true

This needs a comment what `enableGccExternalBootstrapForStdenv` is supposed to do.
