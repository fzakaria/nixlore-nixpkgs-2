From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Mon, 12 Jun 2023 04:18:11 +0000
Message-ID: <237151.rc1226065874@nixpkgs.nixlore.dev>
In-Reply-To: <237151.rc1225949359@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.rc1225949359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1226065874
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +, lib, makeWrapper, perl, stdenv, texinfo, unzip, which }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "djgpp";
> +  version = "12.1.0";
> +  buildVersion = if i686Build then "${version}-i686" else "${version}";
> +
> +  # adapted from https://github.com/andrewwutw/build-djgpp/blob/master/script/12.1.0

@AndersonTorres actually I'm not sure about this, the values aren't used in any of the subsequent shell contexts, is it enough just to group them? I don't know how fetchUrl can access an envvar. reverted for now.
