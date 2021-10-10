From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp: support cross-compilation
Date: Sun, 10 Oct 2021 20:32:34 +0000
Message-ID: <141185.rc725694104@nixpkgs.nixlore.dev>
In-Reply-To: <141185.rc725665553@nixpkgs.nixlore.dev>
References: <141185@nixpkgs.nixlore.dev> <141185.rc725665553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141185#discussion_r725694104
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
> @@ -31,18 +32,22 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libpcap
>      openssl
> +    bash

Native bash is part of stdenv but if you're patching a host shebang you need it in the buildinputs like this
